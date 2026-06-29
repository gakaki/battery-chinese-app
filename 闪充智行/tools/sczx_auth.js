#!/usr/bin/env node
const fs = require("fs");
const path = require("path");

const configPath = process.env.SCZX_CONFIG || path.join(process.env.HOME || process.cwd(), ".sczx-battery-monitor", "config.local.json");
const examplePath = path.join(process.cwd(), "config.example.json");
const baseUrl = "https://manage.sczxnet.com:8000";

function usage() {
  console.log(`Usage:
  node tools/sczx_auth.js send-code <phone>
  node tools/sczx_auth.js login <phone> <sms_code>

The login command writes the returned token to config.local.json without printing it.`);
}

function readConfig() {
  const source = fs.existsSync(configPath) ? configPath : examplePath;
  if (!fs.existsSync(source)) {
    throw new Error(`Missing config template: ${examplePath}`);
  }
  return JSON.parse(fs.readFileSync(source, "utf8"));
}

function writeConfig(config) {
  fs.mkdirSync(path.dirname(configPath), { recursive: true });
  fs.writeFileSync(configPath, JSON.stringify(config, null, 2) + "\n");
}

async function request(pathname, options = {}) {
  const url = new URL(baseUrl + pathname);
  const res = await fetch(url, {
    method: options.method || "GET",
    headers: {
      "content-type": "application/json",
      APP: "scw",
      channel: "app_android",
    },
    body: options.body ? JSON.stringify(options.body) : undefined,
  });
  const text = await res.text();
  let json;
  try {
    json = JSON.parse(text);
  } catch {
    json = text;
  }
  if (!res.ok) {
    const msg = typeof json === "string" ? json : JSON.stringify(json);
    throw new Error(`HTTP ${res.status} ${msg.slice(0, 240)}`);
  }
  return json;
}

function extractToken(json) {
  return json?.data?.token || json?.token || "";
}

async function main() {
  const [cmd, phone, code] = process.argv.slice(2);
  if (!cmd || cmd === "-h" || cmd === "--help") {
    usage();
    return;
  }

  if (cmd === "send-code") {
    if (!phone) throw new Error("Missing phone.");
    const json = await request(`/verification/smscode/${encodeURIComponent(phone)}`);
    console.log(JSON.stringify({ ok: true, response: json }, null, 2));
    return;
  }

  if (cmd === "login") {
    if (!phone || !code) throw new Error("Missing phone or sms_code.");
    const json = await request("/login", {
      method: "POST",
      body: { phone, sms_code: code },
    });
    const token = extractToken(json);
    if (!token) {
      console.log(JSON.stringify(json, null, 2));
      throw new Error("Login response did not contain token.");
    }
    const config = readConfig();
    config.baseUrl = config.baseUrl || baseUrl;
    config.batteryCode = config.batteryCode || "BT104805025AXXN251004071";
    config.token = token;
    writeConfig(config);
    console.log(`token_saved: ${configPath}`);
    console.log(`token_length: ${token.length}`);
    return;
  }

  usage();
  throw new Error(`Unknown command: ${cmd}`);
}

main().catch((err) => {
  console.error(err.stack || err.message);
  process.exit(1);
});
