#!/usr/bin/env node

const fs = require("fs");
const path = require("path");
const vm = require("vm");

const [, , frameFile, outDir] = process.argv;

if (!frameFile || !outDir) {
  console.error("Usage: node tools/extract_wxss.js <page-frame.html> <output-dir>");
  process.exit(1);
}

const html = fs.readFileSync(frameFile, "utf8");
const start = html.indexOf("var BASE_DEVICE_WIDTH");
const end = html.indexOf("__mainPageFrameReady__();", start);
if (start < 0 || end < 0) {
  throw new Error("Could not find the WXSS section in page-frame.html");
}

const cssSection = html.slice(start, end);

function readBalancedCall(source, startIndex) {
  const callStart = source.indexOf("setCssToHead(", startIndex);
  if (callStart < 0) return null;

  let i = callStart + "setCssToHead(".length;
  let depth = 1;
  let quote = "";
  let escaped = false;

  for (; i < source.length; i++) {
    const ch = source[i];
    if (quote) {
      if (escaped) {
        escaped = false;
      } else if (ch === "\\") {
        escaped = true;
      } else if (ch === quote) {
        quote = "";
      }
      continue;
    }
    if (ch === '"' || ch === "'" || ch === "`") {
      quote = ch;
      continue;
    }
    if (ch === "(") depth++;
    if (ch === ")") depth--;
    if (depth === 0) {
      return {
        start: callStart,
        args: source.slice(callStart + "setCssToHead(".length, i),
        next: i + 1,
      };
    }
  }
  throw new Error("Unclosed setCssToHead call");
}

function splitTopLevelArgs(args) {
  const out = [];
  let partStart = 0;
  let depth = 0;
  let quote = "";
  let escaped = false;

  for (let i = 0; i < args.length; i++) {
    const ch = args[i];
    if (quote) {
      if (escaped) {
        escaped = false;
      } else if (ch === "\\") {
        escaped = true;
      } else if (ch === quote) {
        quote = "";
      }
      continue;
    }
    if (ch === '"' || ch === "'" || ch === "`") {
      quote = ch;
      continue;
    }
    if ("([{".includes(ch)) depth++;
    if (")]}".includes(ch)) depth--;
    if (ch === "," && depth === 0) {
      out.push(args.slice(partStart, i).trim());
      partStart = i + 1;
    }
  }
  out.push(args.slice(partStart).trim());
  return out;
}

function cssFromArray(items) {
  let css = "";
  for (const item of items) {
    if (Array.isArray(item)) {
      if (item[0] === 0) css += `${item[1]}rpx`;
      if (item[0] === 1) {
        // Compiled scoped suffix. For source WXSS restoration this suffix is empty.
      }
      if (item[0] === 2) {
        css += `/* unresolved import _C[${item[1]}] */`;
      }
    } else {
      css += item;
    }
  }
  return css.replace(/\bbody\b/g, "page");
}

function normalizePath(infoArg, fallback) {
  const match = infoArg && infoArg.match(/path\s*:\s*["']([^"']+)["']/);
  if (match) return match[1].replace(/^\.\//, "");
  return fallback;
}

let index = 0;
let anonymous = 0;
const written = [];

while (true) {
  const call = readBalancedCall(cssSection, index);
  if (!call) break;
  index = call.next;

  const args = splitTopLevelArgs(call.args);
  const firstArg = args[0];
  if (!firstArg || firstArg === "[]") continue;

  const cssPath = normalizePath(args[2] || "", `__anonymous_${anonymous++}.wxss`);
  if (!cssPath.endsWith(".wxss")) continue;

  const data = vm.runInNewContext(firstArg, {}, { timeout: 1000 });
  const target = path.join(outDir, cssPath);
  fs.mkdirSync(path.dirname(target), { recursive: true });
  fs.writeFileSync(target, cssFromArray(data), "utf8");
  written.push(cssPath);
}

console.log(`Extracted ${written.length} WXSS files`);
for (const name of written.sort()) console.log(name);
