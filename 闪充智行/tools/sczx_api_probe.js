#!/usr/bin/env node
const fs = require("fs");
const path = require("path");

const candidates = [
  process.env.SCZX_CONFIG,
  path.join(process.cwd(), "config.local.json"),
  path.join(process.cwd(), "config.json"),
  path.join(process.env.HOME || "", ".sczx-battery-monitor", "config.local.json"),
  path.join(process.env.HOME || "", ".sczx-battery-monitor", "config.json"),
].filter(Boolean);
const configPath = candidates.find((item) => fs.existsSync(item));
if (!configPath) {
  console.error(`Missing config. Checked:\n${candidates.join("\n")}`);
  console.error("Run the Mac GUI login flow, or: cp config.example.json config.local.json");
  process.exit(1);
}

const config = JSON.parse(fs.readFileSync(configPath, "utf8"));
const baseUrl = (config.baseUrl || "https://manage.sczxnet.com:8000").replace(/\/+$/, "");
const batteryCode = config.batteryCode || "BT104805025AXXN251004071";
const token = config.token || "";

if (!token || token.includes("PASTE_YOUR_APP_TOKEN_HERE")) {
  console.error("Please fill config.local.json token with your App-Token.");
  process.exit(1);
}

async function request(pathname, query = {}) {
  const url = new URL(baseUrl + pathname);
  Object.entries(query).forEach(([key, value]) => {
    if (value !== undefined && value !== null && value !== "") url.searchParams.set(key, value);
  });
  const headers = {
    "content-type": "application/json",
    APP: "scw",
    channel: "app_android",
    token,
  };
  if (config.operator) headers.operator = config.operator;
  const res = await fetch(url, { headers });
  const body = await res.text();
  let json;
  try {
    json = JSON.parse(body);
  } catch {
    json = body;
  }
  if (!res.ok) {
    const msg = typeof json === "string" ? json : JSON.stringify(json);
    throw new Error(`HTTP ${res.status} ${msg.slice(0, 240)}`);
  }
  return json;
}

function dataOf(value) {
  if (value && typeof value === "object" && !Array.isArray(value) && value.data) return value.data;
  return value;
}

function arrayOf(value) {
  const data = dataOf(value);
  if (Array.isArray(data)) return data;
  if (data && Array.isArray(data.results)) return data.results;
  return [];
}

function pickBmsSn(list) {
  const hit = list.find((item) => item.sn === batteryCode || item.bms_sn === batteryCode);
  return hit && (hit.bms_sn || (hit.bms_info && hit.bms_info.bms_sn));
}

(async () => {
  const bmsSn = config.bmsSn || "";
  let resolvedBmsSn = bmsSn || batteryCode;
  let list = [];

  try {
    const own = await request("/batterys/my_batteries/", { page: 1, size: 50 });
    list = arrayOf(own);
    resolvedBmsSn = pickBmsSn(list) || resolvedBmsSn;
    console.log(`own_batteries: ${list.length} item(s)`);
  } catch (err) {
    console.log(`own_batteries_error: ${err.message}`);
  }

  if (!bmsSn && resolvedBmsSn === batteryCode) {
    try {
      const inquiry = dataOf(await request(`/batterys/inquiry/${encodeURIComponent(batteryCode)}/`));
      resolvedBmsSn = inquiry.bms_sn || inquiry.bmsSn || resolvedBmsSn;
      console.log(`inquiry_sn: ${inquiry.sn || "--"} bms_sn: ${resolvedBmsSn}`);
    } catch (err) {
      console.log(`inquiry_error: ${err.message}`);
    }
  }

  const bms = dataOf(await request("/bms/", { bms_sn: resolvedBmsSn }));
  const summary = {
    batteryCode,
    bmsSn: bms.bms_sn || resolvedBmsSn,
    soc: bms.soc,
    status: bms.statusName || bms.status,
    remaining_range: bms.remaining_range,
    totalV: bms.totalV,
    currentA: bms.currentA,
    minV: bms.minV,
    maxV: bms.maxV,
    vcellMaxVolDiff: typeof bms.vcellMaxVolDiff === "number" && bms.vcellMaxVolDiff > 20
      ? bms.vcellMaxVolDiff / 1000
      : bms.vcellMaxVolDiff,
    lat: bms.lat,
    lng: bms.lng,
    uploadTime: bms.uploadTime,
  };
  console.log(JSON.stringify(summary, null, 2));
})().catch((err) => {
  console.error(err.stack || err.message);
  process.exit(1);
});
