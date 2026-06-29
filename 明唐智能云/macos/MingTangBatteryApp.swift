import AppKit
import Foundation

struct BatterySnapshot {
    let ok: Bool
    let message: String?
    let socPercent: String?
    let deltaMv: String?
    let voltageV: String?
    let capacityAh: String?
    let latitude: String?
    let longitude: String?
    let fetchedAt: Date

    var mapURL: URL? {
        guard let latitude, let longitude else { return nil }
        return URL(string: "http://maps.apple.com/?ll=\(latitude),\(longitude)")
    }

    static func fromJSON(_ object: [String: Any]) -> BatterySnapshot {
        let ok = object["ok"] as? Bool ?? false
        return BatterySnapshot(
            ok: ok,
            message: stringValue(object["error"]) ?? stringValue(object["message"]),
            socPercent: stringValue(object["soc_percent"]),
            deltaMv: stringValue(object["delta_mv"]),
            voltageV: stringValue(object["voltage_v"]),
            capacityAh: stringValue(object["left_soc_ah"]),
            latitude: stringValue(object["lat"]),
            longitude: stringValue(object["lng"]),
            fetchedAt: Date()
        )
    }

    static func failure(_ message: String) -> BatterySnapshot {
        BatterySnapshot(
            ok: false,
            message: message,
            socPercent: nil,
            deltaMv: nil,
            voltageV: nil,
            capacityAh: nil,
            latitude: nil,
            longitude: nil,
            fetchedAt: Date()
        )
    }
}

struct BatteryDisplay {
    let menuTitle: String
    let batteryLine: String
    let voltageLine: String
    let gpsLine: String
    let updateLine: String
    let statusLine: String
    let widgetText: String
    let mapURL: URL?

    static let waiting = BatteryDisplay(
        menuTitle: "电池 --",
        batteryLine: "电量 --    压差 --",
        voltageLine: "电压 --    容量 --",
        gpsLine: "GPS --",
        updateLine: "更新 --",
        statusLine: "等待首次刷新",
        widgetText: "电量 --    压差 --\n电压 --    容量 --\nGPS --\n等待首次刷新",
        mapURL: nil
    )
}

final class BatteryPreferences {
    private enum Key {
        static let refreshInterval = "refreshIntervalSeconds"
        static let showWidget = "showFloatingWidget"
        static let widgetOriginX = "widgetOriginX"
        static let widgetOriginY = "widgetOriginY"
    }

    static let refreshOptions = [5, 10, 30, 60, 300]
    static let defaultRefreshInterval = 10

    var refreshIntervalSeconds: Int {
        get {
            let saved = UserDefaults.standard.integer(forKey: Key.refreshInterval)
            return BatteryPreferences.refreshOptions.contains(saved) ? saved : BatteryPreferences.defaultRefreshInterval
        }
        set {
            let value = BatteryPreferences.refreshOptions.contains(newValue) ? newValue : BatteryPreferences.defaultRefreshInterval
            UserDefaults.standard.set(value, forKey: Key.refreshInterval)
        }
    }

    var showWidget: Bool {
        get {
            if UserDefaults.standard.object(forKey: Key.showWidget) == nil {
                return true
            }
            return UserDefaults.standard.bool(forKey: Key.showWidget)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Key.showWidget)
        }
    }

    var widgetOrigin: NSPoint? {
        get {
            guard
                UserDefaults.standard.object(forKey: Key.widgetOriginX) != nil,
                UserDefaults.standard.object(forKey: Key.widgetOriginY) != nil
            else {
                return nil
            }
            return NSPoint(
                x: UserDefaults.standard.double(forKey: Key.widgetOriginX),
                y: UserDefaults.standard.double(forKey: Key.widgetOriginY)
            )
        }
        set {
            guard let newValue else { return }
            UserDefaults.standard.set(Double(newValue.x), forKey: Key.widgetOriginX)
            UserDefaults.standard.set(Double(newValue.y), forKey: Key.widgetOriginY)
        }
    }
}

final class BatterySnapshotService {
    private let scriptPath: String
    private let configPath: String?
    private var inFlight = false
    private var currentProcess: Process?

    init(scriptPath: String, configPath: String?) {
        self.scriptPath = scriptPath
        self.configPath = configPath
    }

    func fetch(completion: @escaping (BatterySnapshot) -> Void) {
        guard !inFlight else { return }
        inFlight = true

        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/python3")
        var args = [scriptPath]
        if let configPath, !configPath.isEmpty {
            args += ["--config", configPath]
        }
        args += ["snapshot", "--with-graph"]
        process.arguments = args

        let stdout = Pipe()
        let stderr = Pipe()
        process.standardOutput = stdout
        process.standardError = stderr
        currentProcess = process

        DispatchQueue.global(qos: .utility).async {
            let snapshot: BatterySnapshot
            do {
                try process.run()
                process.waitUntilExit()
                let data = stdout.fileHandleForReading.readDataToEndOfFile()
                if process.terminationStatus != 0 {
                    let errorData = stderr.fileHandleForReading.readDataToEndOfFile()
                    let errorText = String(data: errorData, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines)
                    snapshot = .failure(errorText?.isEmpty == false ? errorText! : "真实 API 读取失败")
                } else if let object = try JSONSerialization.jsonObject(with: data) as? [String: Any] {
                    snapshot = BatterySnapshot.fromJSON(object)
                } else {
                    snapshot = .failure("真实 API 返回无法解析")
                }
            } catch {
                snapshot = .failure(error.localizedDescription)
            }

            DispatchQueue.main.async {
                self.currentProcess = nil
                self.inFlight = false
                completion(snapshot)
            }
        }
    }

    func cancel() {
        currentProcess?.terminate()
        currentProcess = nil
        inFlight = false
    }
}

final class BatteryWidgetContentView: NSView {
    weak var windowController: BatteryWidgetWindowController?
    private var mouseDownLocation: NSPoint?
    private var windowOriginAtMouseDown: NSPoint?

    override func mouseDown(with event: NSEvent) {
        mouseDownLocation = NSEvent.mouseLocation
        windowOriginAtMouseDown = window?.frame.origin
    }

    override func mouseDragged(with event: NSEvent) {
        guard let window, let mouseDownLocation, let windowOriginAtMouseDown else { return }
        let currentLocation = NSEvent.mouseLocation
        let deltaX = currentLocation.x - mouseDownLocation.x
        let deltaY = currentLocation.y - mouseDownLocation.y
        window.setFrameOrigin(NSPoint(x: windowOriginAtMouseDown.x + deltaX, y: windowOriginAtMouseDown.y + deltaY))
    }

    override func mouseUp(with event: NSEvent) {
        if let origin = window?.frame.origin {
            windowController?.persistOrigin(origin)
        }
        mouseDownLocation = nil
        windowOriginAtMouseDown = nil
    }
}

final class BatteryWidgetWindowController {
    private var window: NSWindow?
    private let titleLabel = NSTextField(labelWithString: "明唐电池")
    private let percentLabel = NSTextField(labelWithString: "--%")
    private let detailsLabel = NSTextField(labelWithString: BatteryDisplay.waiting.widgetText)
    private let preferences: BatteryPreferences

    init(preferences: BatteryPreferences) {
        self.preferences = preferences
    }

    var isVisible: Bool {
        window?.isVisible ?? false
    }

    func show() {
        if window == nil {
            buildWindow()
        }
        window?.makeKeyAndOrderFront(nil)
    }

    func hide() {
        window?.orderOut(nil)
    }

    func update(_ display: BatteryDisplay) {
        percentLabel.stringValue = display.menuTitle
        detailsLabel.stringValue = display.widgetText
    }

    func persistOrigin(_ origin: NSPoint) {
        preferences.widgetOrigin = origin
    }

    private func buildWindow() {
        guard let screen = NSScreen.main else { return }
        let width: CGFloat = 440
        let height: CGFloat = 236
        let savedOrigin = preferences.widgetOrigin
        let frame = NSRect(
            x: savedOrigin?.x ?? screen.visibleFrame.maxX - width - 24,
            y: savedOrigin?.y ?? screen.visibleFrame.maxY - height - 24,
            width: width,
            height: height
        )

        let nextWindow = NSWindow(contentRect: frame, styleMask: [.borderless], backing: .buffered, defer: false)
        nextWindow.level = .floating
        nextWindow.isOpaque = false
        nextWindow.backgroundColor = NSColor.black.withAlphaComponent(0.80)
        nextWindow.hasShadow = true
        nextWindow.collectionBehavior = [.canJoinAllSpaces, .stationary]
        nextWindow.isMovableByWindowBackground = true

        let content = BatteryWidgetContentView(frame: NSRect(x: 0, y: 0, width: width, height: height))
        content.windowController = self
        titleLabel.frame = NSRect(x: 24, y: height - 48, width: width - 48, height: 26)
        titleLabel.font = NSFont.systemFont(ofSize: 16, weight: .medium)
        titleLabel.textColor = NSColor.white.withAlphaComponent(0.72)

        percentLabel.frame = NSRect(x: 24, y: height - 96, width: width - 48, height: 42)
        percentLabel.font = NSFont.monospacedDigitSystemFont(ofSize: 34, weight: .bold)
        percentLabel.textColor = .white

        detailsLabel.frame = NSRect(x: 24, y: 22, width: width - 48, height: height - 126)
        detailsLabel.font = NSFont.monospacedDigitSystemFont(ofSize: 17, weight: .semibold)
        detailsLabel.textColor = NSColor.white.withAlphaComponent(0.92)
        detailsLabel.maximumNumberOfLines = 0
        detailsLabel.lineBreakMode = .byWordWrapping

        content.addSubview(titleLabel)
        content.addSubview(percentLabel)
        content.addSubview(detailsLabel)
        nextWindow.contentView = content
        window = nextWindow
    }
}

final class MingTangBatteryApp: NSObject, NSApplicationDelegate {
    private let preferences = BatteryPreferences()
    private lazy var widgetController = BatteryWidgetWindowController(preferences: preferences)
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private let service: BatterySnapshotService
    private var timer: Timer?
    private var latestGoodSnapshot: BatterySnapshot?
    private var latestMapURL: URL?

    private let batteryItem = NSMenuItem(title: BatteryDisplay.waiting.batteryLine, action: nil, keyEquivalent: "")
    private let voltageItem = NSMenuItem(title: BatteryDisplay.waiting.voltageLine, action: nil, keyEquivalent: "")
    private let gpsItem = NSMenuItem(title: BatteryDisplay.waiting.gpsLine, action: nil, keyEquivalent: "")
    private let updateItem = NSMenuItem(title: BatteryDisplay.waiting.updateLine, action: nil, keyEquivalent: "")
    private let statusLineItem = NSMenuItem(title: BatteryDisplay.waiting.statusLine, action: nil, keyEquivalent: "")
    private let widgetToggleItem = NSMenuItem(title: "隐藏悬浮窗", action: #selector(toggleWidget), keyEquivalent: "w")
    private let mapItem = NSMenuItem(title: "打开地图", action: #selector(openMap), keyEquivalent: "m")
    private var intervalItems: [Int: NSMenuItem] = [:]

    override init() {
        service = BatterySnapshotService(scriptPath: MingTangBatteryApp.resolveScriptPath(), configPath: ProcessInfo.processInfo.environment["MT_BMS_CONFIG"])
        super.init()
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)
        buildMenu()
        apply(BatteryDisplay.waiting)

        if preferences.showWidget {
            widgetController.show()
        }
        updateWidgetMenuTitle()
        restartTimer()
        refreshNow()
    }

    func applicationWillTerminate(_ notification: Notification) {
        timer?.invalidate()
        service.cancel()
    }

    @objc private func refreshNow() {
        statusLineItem.title = "正在刷新真实 API..."
        service.fetch { [weak self] snapshot in
            self?.handle(snapshot)
        }
    }

    @objc private func setRefreshInterval(_ sender: NSMenuItem) {
        guard let seconds = sender.representedObject as? Int else { return }
        preferences.refreshIntervalSeconds = seconds
        updateIntervalChecks()
        restartTimer()
        refreshNow()
    }

    @objc private func toggleWidget() {
        if widgetController.isVisible {
            widgetController.hide()
            preferences.showWidget = false
        } else {
            widgetController.show()
            preferences.showWidget = true
        }
        updateWidgetMenuTitle()
    }

    @objc private func openMap() {
        guard let latestMapURL else { return }
        NSWorkspace.shared.open(latestMapURL)
    }

    @objc private func quit() {
        timer?.invalidate()
        service.cancel()
        NSApp.terminate(nil)
    }

    private func buildMenu() {
        statusItem.button?.title = BatteryDisplay.waiting.menuTitle

        [batteryItem, voltageItem, gpsItem, updateItem, statusLineItem].forEach { $0.isEnabled = false }
        widgetToggleItem.target = self
        mapItem.target = self
        mapItem.isEnabled = false

        let refreshItem = NSMenuItem(title: "刷新", action: #selector(refreshNow), keyEquivalent: "r")
        refreshItem.target = self

        let intervalMenu = NSMenu()
        for seconds in BatteryPreferences.refreshOptions {
            let item = NSMenuItem(title: intervalTitle(seconds), action: #selector(setRefreshInterval(_:)), keyEquivalent: "")
            item.target = self
            item.representedObject = seconds
            intervalMenu.addItem(item)
            intervalItems[seconds] = item
        }
        let intervalRoot = NSMenuItem(title: "自动刷新", action: nil, keyEquivalent: "")
        intervalRoot.submenu = intervalMenu

        let quitItem = NSMenuItem(title: "退出", action: #selector(quit), keyEquivalent: "q")
        quitItem.target = self

        let menu = NSMenu()
        menu.addItem(batteryItem)
        menu.addItem(voltageItem)
        menu.addItem(gpsItem)
        menu.addItem(updateItem)
        menu.addItem(statusLineItem)
        menu.addItem(NSMenuItem.separator())
        menu.addItem(refreshItem)
        menu.addItem(intervalRoot)
        menu.addItem(widgetToggleItem)
        menu.addItem(mapItem)
        menu.addItem(NSMenuItem.separator())
        menu.addItem(quitItem)
        statusItem.menu = menu
        updateIntervalChecks()
    }

    private func handle(_ snapshot: BatterySnapshot) {
        if snapshot.ok {
            latestGoodSnapshot = snapshot
            apply(display(for: snapshot, staleFailure: nil))
            return
        }

        if let latestGoodSnapshot {
            apply(display(for: latestGoodSnapshot, staleFailure: snapshot.message ?? "读取失败"))
        } else {
            apply(display(for: snapshot, staleFailure: snapshot.message ?? "读取失败"))
        }
    }

    private func apply(_ display: BatteryDisplay) {
        statusItem.button?.title = display.menuTitle
        batteryItem.title = display.batteryLine
        voltageItem.title = display.voltageLine
        gpsItem.title = display.gpsLine
        updateItem.title = display.updateLine
        statusLineItem.title = display.statusLine
        latestMapURL = display.mapURL
        mapItem.isEnabled = display.mapURL != nil
        widgetController.update(display)
    }

    private func restartTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: TimeInterval(preferences.refreshIntervalSeconds), repeats: true) { [weak self] _ in
            self?.refreshNow()
        }
    }

    private func updateIntervalChecks() {
        let current = preferences.refreshIntervalSeconds
        for (seconds, item) in intervalItems {
            item.state = seconds == current ? .on : .off
        }
    }

    private func updateWidgetMenuTitle() {
        widgetToggleItem.title = widgetController.isVisible ? "隐藏悬浮窗" : "显示悬浮窗"
    }

    private static func resolveScriptPath() -> String {
        let fm = FileManager.default
        if let envPath = ProcessInfo.processInfo.environment["MT_BMS_SCRIPT"], !envPath.isEmpty {
            return envPath
        }

        var candidates = ["\(fm.currentDirectoryPath)/tools/mt_battery_api.py"]
        if let executableURL = Bundle.main.executableURL {
            let projectRoot = executableURL.deletingLastPathComponent().deletingLastPathComponent()
            candidates.append(projectRoot.appendingPathComponent("tools/mt_battery_api.py").path)
        }
        return candidates.first { fm.fileExists(atPath: $0) } ?? candidates[0]
    }
}

func stringValue(_ value: Any?) -> String? {
    guard let value else { return nil }
    if let string = value as? String, !string.isEmpty { return string }
    if let number = value as? NSNumber { return number.stringValue }
    return nil
}

func metric(_ value: String?, unit: String) -> String {
    guard let value, !value.isEmpty, value != "--" else { return "--" }
    return "\(value)\(unit)"
}

func intervalTitle(_ seconds: Int) -> String {
    switch seconds {
    case 5:
        return "5 秒"
    case 10:
        return "10 秒"
    case 30:
        return "30 秒"
    case 60:
        return "1 分钟"
    case 300:
        return "5 分钟"
    default:
        return "\(seconds) 秒"
    }
}

func timeText(_ date: Date) -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "HH:mm:ss"
    return formatter.string(from: date)
}

func display(for snapshot: BatterySnapshot, staleFailure: String?) -> BatteryDisplay {
    let soc = snapshot.socPercent ?? "--"
    let delta = snapshot.deltaMv
    let voltage = snapshot.voltageV
    let capacity = snapshot.capacityAh
    let gps = snapshot.latitude.flatMap { lat in snapshot.longitude.map { "\(lat), \($0)" } } ?? "--"
    let statusLine: String
    if let staleFailure {
        statusLine = "读取失败，保留上次成功数据：\(staleFailure)"
    } else if snapshot.ok {
        statusLine = "真实 API 已刷新"
    } else {
        statusLine = "读取失败：\(snapshot.message ?? "--")"
    }
    let titleDelta = delta.map { " Δ\($0)mV" } ?? ""
    let menuTitle = snapshot.ok || staleFailure != nil ? "\(soc)%\(titleDelta)" : "电池 --"
    let batteryLine = "电量 \(metric(snapshot.socPercent, unit: "%"))    压差 \(metric(delta, unit: "mV"))"
    let voltageLine = "电压 \(metric(voltage, unit: "V"))    容量 \(metric(capacity, unit: "Ah"))"
    let gpsLine = "GPS \(gps)"
    let updateLine = "更新 \(timeText(snapshot.fetchedAt))"
    let widgetText = """
    \(batteryLine)
    \(voltageLine)
    \(gpsLine)
    \(updateLine)
    \(statusLine)
    """
    return BatteryDisplay(
        menuTitle: menuTitle,
        batteryLine: batteryLine,
        voltageLine: voltageLine,
        gpsLine: gpsLine,
        updateLine: updateLine,
        statusLine: statusLine,
        widgetText: widgetText,
        mapURL: snapshot.mapURL
    )
}

let app = NSApplication.shared
let delegate = MingTangBatteryApp()
app.delegate = delegate
app.run()
