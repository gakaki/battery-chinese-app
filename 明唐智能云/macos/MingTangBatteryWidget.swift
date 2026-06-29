import AppKit
import Foundation

struct BatteryDisplay {
    let title: String
    let body: String

    static let unavailable = BatteryDisplay(title: "电池 --", body: "电量 --\n压差 --\nGPS --\n更新 --")
}

func snapshotString(_ object: [String: Any], _ key: String) -> String? {
    guard let value = object[key] else { return nil }
    if let string = value as? String, !string.isEmpty { return string }
    if let number = value as? NSNumber { return number.stringValue }
    return nil
}

func metric(_ value: String?, unit: String) -> String {
    guard let value, !value.isEmpty, value != "--" else { return "--" }
    return "\(value)\(unit)"
}

func nowText() -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "HH:mm:ss"
    return formatter.string(from: Date())
}

func display(from object: [String: Any]) -> BatteryDisplay {
    guard object["ok"] as? Bool != false else {
        let message = snapshotString(object, "error") ?? snapshotString(object, "message") ?? "--"
        return BatteryDisplay(title: "电池 --", body: "读取失败\n\(message)\n更新 \(nowText())")
    }

    let soc = snapshotString(object, "soc_percent") ?? "--"
    let delta = snapshotString(object, "delta_mv")
    let voltage = snapshotString(object, "voltage_v")
    let capacity = snapshotString(object, "left_soc_ah")
    let lat = snapshotString(object, "lat")
    let lng = snapshotString(object, "lng")
    let gps = lat.flatMap { latValue in lng.map { "\(latValue), \($0)" } } ?? "--"

    return BatteryDisplay(
        title: "\(soc)% 电池",
        body: """
        电量 \(metric(soc, unit: "%"))    压差 \(metric(delta, unit: "mV"))
        电压 \(metric(voltage, unit: "V"))  容量 \(metric(capacity, unit: "Ah"))
        GPS \(gps)
        更新 \(nowText())
        """
    )
}

final class BatteryWidgetApp: NSObject, NSApplicationDelegate {
    private var window: NSWindow!
    private let label = NSTextField(labelWithString: BatteryDisplay.unavailable.body)
    private var timer: Timer?
    private let scriptPath = BatteryWidgetApp.resolveScriptPath()
    private let configPath = ProcessInfo.processInfo.environment["MT_BMS_CONFIG"]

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
        guard let screen = NSScreen.main else { return }
        let width: CGFloat = 320
        let height: CGFloat = 128
        let frame = NSRect(
            x: screen.visibleFrame.maxX - width - 18,
            y: screen.visibleFrame.maxY - height - 18,
            width: width,
            height: height
        )

        window = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
        window.level = .floating
        window.isOpaque = false
        window.backgroundColor = NSColor.black.withAlphaComponent(0.76)
        window.hasShadow = true
        window.collectionBehavior = [.canJoinAllSpaces, .stationary]

        label.frame = NSRect(x: 14, y: 12, width: width - 28, height: height - 24)
        label.alignment = .left
        label.font = NSFont.monospacedDigitSystemFont(ofSize: 14, weight: .semibold)
        label.textColor = .white
        label.maximumNumberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        window.contentView = label
        window.makeKeyAndOrderFront(nil)

        refreshNow()
        timer = Timer.scheduledTimer(withTimeInterval: 10, repeats: true) { [weak self] _ in
            self?.refreshNow()
        }
    }

    private func refreshNow() {
        DispatchQueue.global(qos: .utility).async {
            let nextDisplay = self.fetchDisplay()
            DispatchQueue.main.async {
                self.label.stringValue = nextDisplay.body
            }
        }
    }

    private func fetchDisplay() -> BatteryDisplay {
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
            return display(from: object)
        } catch {
            return .unavailable
        }
    }
}

let app = NSApplication.shared
let delegate = BatteryWidgetApp()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
