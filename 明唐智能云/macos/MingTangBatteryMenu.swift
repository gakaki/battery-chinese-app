import AppKit
import Foundation

struct BatteryMenuDisplay {
    let title: String
    let batteryLine: String
    let voltageLine: String
    let gpsLine: String
    let updateLine: String
    let mapURL: URL?

    static let unavailable = BatteryMenuDisplay(
        title: "电池 --",
        batteryLine: "电量 --",
        voltageLine: "电压 --",
        gpsLine: "GPS --",
        updateLine: "更新 --",
        mapURL: nil
    )
}

func menuSnapshotString(_ object: [String: Any], _ key: String) -> String? {
    guard let value = object[key] else { return nil }
    if let string = value as? String, !string.isEmpty { return string }
    if let number = value as? NSNumber { return number.stringValue }
    return nil
}

func menuMetric(_ value: String?, unit: String) -> String {
    guard let value, !value.isEmpty, value != "--" else { return "--" }
    return "\(value)\(unit)"
}

func menuNowText() -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "HH:mm:ss"
    return formatter.string(from: Date())
}

func menuDisplay(from object: [String: Any]) -> BatteryMenuDisplay {
    guard object["ok"] as? Bool != false else {
        let message = menuSnapshotString(object, "error") ?? menuSnapshotString(object, "message") ?? "--"
        return BatteryMenuDisplay(
            title: "电池 --",
            batteryLine: "读取失败 \(message)",
            voltageLine: "电压 --",
            gpsLine: "GPS --",
            updateLine: "更新 \(menuNowText())",
            mapURL: nil
        )
    }

    let soc = menuSnapshotString(object, "soc_percent") ?? "--"
    let delta = menuSnapshotString(object, "delta_mv")
    let voltage = menuSnapshotString(object, "voltage_v")
    let capacity = menuSnapshotString(object, "left_soc_ah")
    let lat = menuSnapshotString(object, "lat")
    let lng = menuSnapshotString(object, "lng")
    let gps = lat.flatMap { latValue in lng.map { "\(latValue), \($0)" } } ?? "--"
    let mapURL = lat.flatMap { latValue in
        lng.flatMap { URL(string: "http://maps.apple.com/?ll=\(latValue),\($0)") }
    }
    let deltaTitle = delta.map { " Δ\($0)mV" } ?? ""

    return BatteryMenuDisplay(
        title: "\(soc)%\(deltaTitle)",
        batteryLine: "电量 \(menuMetric(soc, unit: "%"))    压差 \(menuMetric(delta, unit: "mV"))",
        voltageLine: "电压 \(menuMetric(voltage, unit: "V"))    容量 \(menuMetric(capacity, unit: "Ah"))",
        gpsLine: "GPS \(gps)",
        updateLine: "更新 \(menuNowText())",
        mapURL: mapURL
    )
}

final class BatteryMenuApp: NSObject, NSApplicationDelegate {
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private var timer: Timer?
    private let scriptPath: String
    private let configPath: String?
    private let batteryItem = NSMenuItem(title: "电量 --", action: nil, keyEquivalent: "")
    private let voltageItem = NSMenuItem(title: "电压 --", action: nil, keyEquivalent: "")
    private let gpsItem = NSMenuItem(title: "GPS --", action: nil, keyEquivalent: "")
    private let updateItem = NSMenuItem(title: "更新 --", action: nil, keyEquivalent: "")
    private let mapItem = NSMenuItem(title: "打开地图", action: #selector(openMap), keyEquivalent: "m")
    private var latestMapURL: URL?

    override init() {
        self.scriptPath = BatteryMenuApp.resolveScriptPath()
        self.configPath = ProcessInfo.processInfo.environment["MT_BMS_CONFIG"]
        super.init()
    }

    private static func resolveScriptPath() -> String {
        let fm = FileManager.default
        if let envPath = ProcessInfo.processInfo.environment["MT_BMS_SCRIPT"], !envPath.isEmpty {
            return envPath
        }

        var candidates = [
            "\(fm.currentDirectoryPath)/tools/mt_battery_api.py"
        ]
        if let executableURL = Bundle.main.executableURL {
            let projectRoot = executableURL.deletingLastPathComponent().deletingLastPathComponent()
            candidates.append(projectRoot.appendingPathComponent("tools/mt_battery_api.py").path)
        }
        return candidates.first { fm.fileExists(atPath: $0) } ?? candidates[0]
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem.button?.title = BatteryMenuDisplay.unavailable.title

        [batteryItem, voltageItem, gpsItem, updateItem].forEach { $0.isEnabled = false }
        mapItem.target = self
        mapItem.isEnabled = false

        let refreshItem = NSMenuItem(title: "刷新", action: #selector(refreshNow), keyEquivalent: "r")
        refreshItem.target = self
        let quitItem = NSMenuItem(title: "退出", action: #selector(quit), keyEquivalent: "q")
        quitItem.target = self

        let menu = NSMenu()
        menu.addItem(batteryItem)
        menu.addItem(voltageItem)
        menu.addItem(gpsItem)
        menu.addItem(updateItem)
        menu.addItem(mapItem)
        menu.addItem(NSMenuItem.separator())
        menu.addItem(refreshItem)
        menu.addItem(NSMenuItem.separator())
        menu.addItem(quitItem)
        statusItem.menu = menu

        refreshNow()
        timer = Timer.scheduledTimer(withTimeInterval: 10, repeats: true) { [weak self] _ in
            self?.refreshNow()
        }
    }

    @objc private func refreshNow() {
        DispatchQueue.global(qos: .utility).async {
            let nextDisplay = self.fetchDisplay()
            DispatchQueue.main.async {
                self.statusItem.button?.title = nextDisplay.title
                self.batteryItem.title = nextDisplay.batteryLine
                self.voltageItem.title = nextDisplay.voltageLine
                self.gpsItem.title = nextDisplay.gpsLine
                self.updateItem.title = nextDisplay.updateLine
                self.latestMapURL = nextDisplay.mapURL
                self.mapItem.isEnabled = nextDisplay.mapURL != nil
            }
        }
    }

    private func fetchDisplay() -> BatteryMenuDisplay {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/python3")
        var args = [scriptPath]
        if let configPath, !configPath.isEmpty {
            args += ["--config", configPath]
        }
        args += ["snapshot", "--with-graph"]
        process.arguments = args

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = Pipe()
        do {
            try process.run()
            process.waitUntilExit()
            let data = pipe.fileHandleForReading.readDataToEndOfFile()
            guard let object = try JSONSerialization.jsonObject(with: data) as? [String: Any] else {
                return .unavailable
            }
            return menuDisplay(from: object)
        } catch {
            return .unavailable
        }
    }

    @objc private func openMap() {
        guard let latestMapURL else { return }
        NSWorkspace.shared.open(latestMapURL)
    }

    @objc private func quit() {
        NSApp.terminate(nil)
    }
}

let app = NSApplication.shared
let delegate = BatteryMenuApp()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
