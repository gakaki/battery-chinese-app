import AppKit
import Foundation

let defaultBaseUrl = "https://manage.sczxnet.com:8000"
let defaultBatteryCode = "BT104805025AXXN251004071"

struct MonitorConfig: Codable {
    var baseUrl: String
    var batteryCode: String
    var bmsSn: String?
    var token: String
    var `operator`: String?
    var pollSeconds: Int?
}

struct ConfigStore {
    var config: MonitorConfig
    var loadPath: String?
    var savePath: String
}

struct BatterySnapshot {
    var batteryCode: String
    var bmsSn: String
    var soc: Double?
    var status: String?
    var remainingRange: Double?
    var totalV: Double?
    var currentA: Double?
    var maxT: Double?
    var minV: Double?
    var maxV: Double?
    var soh: Double?
    var cycles: Double?
    var rssi: Double?
    var vcellMaxVolDiff: Double?
    var lat: Double?
    var lng: Double?
    var uploadTime: String?
    var raw: [String: Any]
}

func defaultConfig() -> MonitorConfig {
    MonitorConfig(
        baseUrl: defaultBaseUrl,
        batteryCode: defaultBatteryCode,
        bmsSn: "",
        token: "",
        operator: "",
        pollSeconds: 60
    )
}

enum ApiError: Error, LocalizedError {
    case configMissing(String)
    case invalidURL(String)
    case http(Int, String)
    case invalidJSON
    case authMissing
    case batteryNotFound

    var errorDescription: String? {
        switch self {
        case .configMissing(let path): return "配置不存在: \(path)"
        case .invalidURL(let url): return "URL 无效: \(url)"
        case .http(let code, let body): return "HTTP \(code): \(body.prefix(160))"
        case .invalidJSON: return "返回不是 JSON"
        case .authMissing: return "请在配置里填入 App-Token"
        case .batteryNotFound: return "未找到目标电池或 BMS 数据"
        }
    }
}

final class SCZXClient {
    private let config: MonitorConfig
    private let session = URLSession(configuration: .default)

    init(config: MonitorConfig) {
        self.config = config
    }

    func fetchSnapshot() async throws -> BatterySnapshot {
        if config.token.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
            config.token.contains("PASTE_YOUR_APP_TOKEN_HERE") {
            throw ApiError.authMissing
        }

        let configuredBms = (config.bmsSn ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let primary = configuredBms.isEmpty ? config.batteryCode : configuredBms

        if let snapshot = try? await fetchBmsSnapshot(bmsSn: primary, batteryCode: config.batteryCode),
           isUsableSnapshot(snapshot) {
            return snapshot
        }

        if let item = try? await findBatteryInOwnList() {
            let bmsSn = stringValue(item["bms_sn"]) ?? stringValue(item["bmsSn"]) ?? primary
            if let snapshot = try? await fetchBmsSnapshot(bmsSn: bmsSn, batteryCode: stringValue(item["sn"]) ?? config.batteryCode) {
                return snapshot
            }
            if let bmsInfo = item["bms_info"] as? [String: Any] {
                return makeSnapshot(from: bmsInfo, bmsSn: bmsSn, batteryCode: stringValue(item["sn"]) ?? config.batteryCode)
            }
        }

        if let inquiry = try? await request(path: "/batterys/inquiry/\(config.batteryCode)/") as? [String: Any] {
            let bmsSn = stringValue(inquiry["bms_sn"]) ?? stringValue(inquiry["bmsSn"])
            if let bmsSn, let snapshot = try? await fetchBmsSnapshot(bmsSn: bmsSn, batteryCode: stringValue(inquiry["sn"]) ?? config.batteryCode) {
                return snapshot
            }
        }

        throw ApiError.batteryNotFound
    }

    private func fetchBmsSnapshot(bmsSn: String, batteryCode: String) async throws -> BatterySnapshot {
        let json = try await request(path: "/bms/", query: ["bms_sn": bmsSn])
        guard let object = normalizeObject(json) else { throw ApiError.invalidJSON }
        return makeSnapshot(from: object, bmsSn: stringValue(object["bms_sn"]) ?? bmsSn, batteryCode: batteryCode)
    }

    private func findBatteryInOwnList() async throws -> [String: Any]? {
        let json = try await request(path: "/batterys/my_batteries/", query: ["page": "1", "size": "50"])
        let list = normalizeArray(json)
        return list.first { item in
            stringValue(item["sn"]) == config.batteryCode || stringValue(item["bms_sn"]) == config.batteryCode
        }
    }

    private func request(path: String, query: [String: String] = [:]) async throws -> Any {
        let base = config.baseUrl.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        guard var components = URLComponents(string: base + path) else {
            throw ApiError.invalidURL(base + path)
        }
        if !query.isEmpty {
            components.queryItems = query.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        guard let url = components.url else { throw ApiError.invalidURL(base + path) }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 12
        request.setValue("application/json", forHTTPHeaderField: "content-type")
        request.setValue("scw", forHTTPHeaderField: "APP")
        request.setValue("app_android", forHTTPHeaderField: "channel")
        request.setValue(config.token, forHTTPHeaderField: "token")
        if let op = config.operator, !op.isEmpty {
            request.setValue(op, forHTTPHeaderField: "operator")
        }

        let (data, response) = try await session.data(for: request)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 200
        guard (200...299).contains(status) else {
            throw ApiError.http(status, String(data: data, encoding: .utf8) ?? "")
        }
        return try JSONSerialization.jsonObject(with: data)
    }

    private func makeSnapshot(from object: [String: Any], bmsSn: String, batteryCode: String) -> BatterySnapshot {
        let status = stringValue(object["statusName"]) ?? statusName(numberValue(object["status"]))
        var diff = numberValue(object["vcellMaxVolDiff"])
        if let value = diff, value > 20 {
            diff = value / 1000.0
        }
        return BatterySnapshot(
            batteryCode: batteryCode,
            bmsSn: stringValue(object["bms_sn"]) ?? bmsSn,
            soc: numberValue(object["soc"]),
            status: status,
            remainingRange: numberValue(object["remaining_range"]),
            totalV: numberValue(object["totalV"]),
            currentA: numberValue(object["currentA"]),
            maxT: numberValue(object["maxT"]),
            minV: numberValue(object["minV"]),
            maxV: numberValue(object["maxV"]),
            soh: numberValue(object["soh"]),
            cycles: numberValue(object["cycles"]),
            rssi: numberValue(object["rssi"]),
            vcellMaxVolDiff: diff,
            lat: numberValue(object["lat"]),
            lng: numberValue(object["lng"]),
            uploadTime: stringValue(object["uploadTime"]),
            raw: object
        )
    }

    private func isUsableSnapshot(_ snapshot: BatterySnapshot) -> Bool {
        snapshot.soc != nil ||
            snapshot.remainingRange != nil ||
            snapshot.totalV != nil ||
            snapshot.currentA != nil ||
            snapshot.lat != nil ||
            snapshot.lng != nil
    }
}

final class SCZXAuthClient {
    private let baseUrl: String
    private let session = URLSession(configuration: .default)

    init(baseUrl: String) {
        self.baseUrl = baseUrl
    }

    func sendCode(phone: String) async throws {
        _ = try await request(path: "/verification/smscode/\(phone.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? phone)", method: "GET")
    }

    func login(phone: String, code: String) async throws -> String {
        let payload: [String: Any] = ["phone": phone, "sms_code": code]
        let json = try await request(path: "/login", method: "POST", body: payload)
        guard let object = normalizeObject(json) else { throw ApiError.invalidJSON }
        if let token = stringValue(object["token"]) {
            return token
        }
        throw ApiError.authMissing
    }

    private func request(path: String, method: String, body: [String: Any]? = nil) async throws -> Any {
        let full = baseUrl.trimmingCharacters(in: CharacterSet(charactersIn: "/")) + path
        guard let url = URL(string: full) else { throw ApiError.invalidURL(full) }
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.timeoutInterval = 20
        request.setValue("application/json", forHTTPHeaderField: "content-type")
        request.setValue("scw", forHTTPHeaderField: "APP")
        request.setValue("app_android", forHTTPHeaderField: "channel")
        if let body {
            request.httpBody = try JSONSerialization.data(withJSONObject: body)
        }

        let (data, response) = try await session.data(for: request)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 200
        guard (200...299).contains(status) else {
            throw ApiError.http(status, String(data: data, encoding: .utf8) ?? "")
        }
        return try JSONSerialization.jsonObject(with: data)
    }
}

func configCandidates() -> (candidates: [String], savePath: String) {
    let env = ProcessInfo.processInfo.environment["SCZX_CONFIG"]
    let cwd = FileManager.default.currentDirectoryPath
    let home = FileManager.default.homeDirectoryForCurrentUser.path
    let homeConfig = "\(home)/.sczx-battery-monitor/config.local.json"
    let candidates = [
        env,
        "\(cwd)/config.local.json",
        "\(cwd)/config.json",
        homeConfig,
        "\(home)/.sczx-battery-monitor/config.json"
    ].compactMap { $0 }
    return (candidates, env ?? homeConfig)
}

func loadConfigStore() throws -> ConfigStore {
    let info = configCandidates()
    if let path = info.candidates.first(where: { FileManager.default.fileExists(atPath: $0) }) {
        let data = try Data(contentsOf: URL(fileURLWithPath: path))
        let config = try JSONDecoder().decode(MonitorConfig.self, from: data)
        return ConfigStore(config: config, loadPath: path, savePath: info.savePath)
    }
    return ConfigStore(config: defaultConfig(), loadPath: nil, savePath: info.savePath)
}

func saveConfig(_ config: MonitorConfig, path: String) throws {
    let url = URL(fileURLWithPath: path)
    try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    let encoder = JSONEncoder()
    encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
    let data = try encoder.encode(config)
    try data.write(to: url, options: [.atomic])
    try FileManager.default.setAttributes([.posixPermissions: 0o600], ofItemAtPath: path)
}

func normalizeObject(_ value: Any) -> [String: Any]? {
    if let object = value as? [String: Any] {
        if let data = object["data"] as? [String: Any] { return data }
        return object
    }
    return nil
}

func normalizeArray(_ value: Any) -> [[String: Any]] {
    if let array = value as? [[String: Any]] { return array }
    if let object = value as? [String: Any] {
        if let data = object["data"] as? [[String: Any]] { return data }
        if let results = object["results"] as? [[String: Any]] { return results }
    }
    return []
}

func stringValue(_ value: Any?) -> String? {
    if let value = value as? String, !value.isEmpty { return value }
    if let value = value as? NSNumber { return value.stringValue }
    return nil
}

func numberValue(_ value: Any?) -> Double? {
    if let value = value as? NSNumber { return value.doubleValue }
    if let value = value as? String { return Double(value) }
    return nil
}

func statusName(_ value: Double?) -> String? {
    guard let value else { return nil }
    switch Int(value) {
    case 0: return "空闲中"
    case 1: return "充电中"
    case 2: return "放电中"
    case -1: return "离线中"
    default: return "\(Int(value))"
    }
}

func fmt(_ value: Double?, suffix: String = "", digits: Int = 0) -> String {
    guard let value else { return "--" }
    return String(format: "%.\(digits)f%@", value, suffix)
}

func gpsText(lat: Double?, lng: Double?) -> String {
    guard let lat, let lng else { return "--" }
    return String(format: "%.6f, %.6f", lat, lng)
}

func displayPath(_ path: String) -> String {
    let home = FileManager.default.homeDirectoryForCurrentUser.path
    if path.hasPrefix(home) {
        return "~" + String(path.dropFirst(home.count))
    }
    return path
}

final class AppDelegate: NSObject, NSApplicationDelegate, NSWindowDelegate {
    private let pollSecondsDefaultsKey = "pollSeconds"
    private let phoneDefaultsKey = "phone"
    private var panel: NSPanel!
    private var titleLabel = NSTextField(labelWithString: "闪充智行电池")
    private var intervalLabel = NSTextField(labelWithString: "自动刷新 60 秒")
    private var socLabel = NSTextField(labelWithString: "--%")
    private var detailLabel = NSTextField(labelWithString: "等待刷新")
    private var telemetryLabel = NSTextField(labelWithString: "电压 --  电流 --  温度 --")
    private var gpsLabel = NSTextField(labelWithString: "GPS --")
    private var healthLabel = NSTextField(labelWithString: "SOH --  循环 --  信号 --")
    private var metaLabel = NSTextField(labelWithString: "")
    private var refreshButton = NSButton(title: "查看电量", target: nil, action: nil)
    private var settingsButton = NSButton(title: "设置", target: nil, action: nil)
    private var authButton = NSButton(title: "登录", target: nil, action: nil)
    private var timer: Timer?
    private var client: SCZXClient?
    private var authClient: SCZXAuthClient?
    private var pollSeconds = 60
    private var config = defaultConfig()
    private var configPath = ""
    private var hasValidToken = false
    private var loginWindow: NSWindow?
    private var phoneField = NSTextField(string: "")
    private var codeField = NSTextField(string: "")
    private var batteryCodeField = NSTextField(string: defaultBatteryCode)
    private var bmsSnField = NSTextField(string: "")
    private var sendCodeButton = NSButton(title: "获取验证码", target: nil, action: nil)
    private var saveConfigButton = NSButton(title: "保存配置", target: nil, action: nil)
    private var loginSubmitButton = NSButton(title: "保存 Token", target: nil, action: nil)
    private var loginStatusLabel = NSTextField(labelWithString: "需要登录后才能请求真实后端")

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        buildMenu()
        buildPanel()
        buildLoginWindow()

        var needsLogin = false
        do {
            let store = try loadConfigStore()
            config = store.config
            configPath = store.savePath
            pollSeconds = loadPollSeconds(configDefault: config.pollSeconds)
            authClient = SCZXAuthClient(baseUrl: config.baseUrl)
            refreshClient()
            syncConfigFields()
            metaLabel.stringValue = config.batteryCode
            hasValidToken = !config.token.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
                !config.token.contains("PASTE_YOUR_APP_TOKEN_HERE")
            updateIntervalLabel()
            if hasValidToken {
                Task { await refresh() }
            } else {
                needsLogin = true
                showError("请先填写手机号并登录")
            }
            scheduleTimer()
        } catch {
            showError(error.localizedDescription)
            needsLogin = true
        }

        showPanel()
        if needsLogin {
            showLoginWindow()
        }
    }

    func applicationWillTerminate(_ notification: Notification) {
        timer?.invalidate()
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        false
    }

    func windowShouldClose(_ sender: NSWindow) -> Bool {
        sender.orderOut(nil)
        return false
    }

    private func buildMenu() {
        let mainMenu = NSMenu()

        let appMenuItem = NSMenuItem()
        mainMenu.addItem(appMenuItem)
        let appMenu = NSMenu(title: "闪充电量")
        appMenuItem.submenu = appMenu

        let refreshItem = NSMenuItem(title: "立即刷新", action: #selector(refreshNow), keyEquivalent: "r")
        refreshItem.target = self
        appMenu.addItem(refreshItem)

        let settingsItem = NSMenuItem(title: "设置 API 刷新时间...", action: #selector(showIntervalSettings), keyEquivalent: ",")
        settingsItem.target = self
        appMenu.addItem(settingsItem)

        let loginItem = NSMenuItem(title: "手机号登录...", action: #selector(showLoginWindow), keyEquivalent: "l")
        loginItem.target = self
        appMenu.addItem(loginItem)

        appMenu.addItem(NSMenuItem.separator())

        let quitItem = NSMenuItem(title: "退出闪充电量", action: #selector(quit), keyEquivalent: "q")
        quitItem.target = self
        appMenu.addItem(quitItem)

        let windowMenuItem = NSMenuItem()
        mainMenu.addItem(windowMenuItem)
        let windowMenu = NSMenu(title: "窗口")
        windowMenuItem.submenu = windowMenu

        let showItem = NSMenuItem(title: "显示悬浮窗", action: #selector(showPanel), keyEquivalent: "0")
        showItem.target = self
        windowMenu.addItem(showItem)

        NSApp.mainMenu = mainMenu
    }

    private func buildPanel() {
        let width: CGFloat = 390
        let height: CGFloat = 270
        let screenFrame = NSScreen.main?.visibleFrame ?? NSRect(x: 0, y: 0, width: 1280, height: 800)
        let origin = NSPoint(x: screenFrame.midX - width / 2, y: screenFrame.maxY - height - 18)
        panel = NSPanel(contentRect: NSRect(origin: origin, size: NSSize(width: width, height: height)),
                        styleMask: [.titled, .closable, .fullSizeContentView],
                        backing: .buffered,
                        defer: false)
        panel.delegate = self
        panel.isFloatingPanel = true
        panel.level = .statusBar
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        panel.titleVisibility = .hidden
        panel.titlebarAppearsTransparent = true
        panel.isMovableByWindowBackground = true
        panel.backgroundColor = .clear
        panel.isOpaque = false

        let content = NSVisualEffectView(frame: NSRect(x: 0, y: 0, width: width, height: height))
        content.material = .hudWindow
        content.blendingMode = .behindWindow
        content.state = .active
        content.wantsLayer = true
        content.layer?.cornerRadius = 12
        content.layer?.masksToBounds = true
        panel.contentView = content

        titleLabel.font = .systemFont(ofSize: 14, weight: .semibold)
        titleLabel.textColor = .labelColor
        titleLabel.frame = NSRect(x: 18, y: 232, width: 148, height: 20)
        content.addSubview(titleLabel)

        intervalLabel.font = .systemFont(ofSize: 12, weight: .regular)
        intervalLabel.textColor = .tertiaryLabelColor
        intervalLabel.alignment = .right
        intervalLabel.frame = NSRect(x: 176, y: 232, width: 194, height: 20)
        content.addSubview(intervalLabel)

        socLabel.font = .systemFont(ofSize: 44, weight: .bold)
        socLabel.textColor = .systemGreen
        socLabel.frame = NSRect(x: 18, y: 148, width: 146, height: 54)
        content.addSubview(socLabel)

        detailLabel.font = .systemFont(ofSize: 13, weight: .regular)
        detailLabel.textColor = .secondaryLabelColor
        detailLabel.frame = NSRect(x: 172, y: 148, width: 198, height: 56)
        detailLabel.maximumNumberOfLines = 3
        content.addSubview(detailLabel)

        telemetryLabel.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
        telemetryLabel.textColor = .labelColor
        telemetryLabel.frame = NSRect(x: 18, y: 112, width: 352, height: 18)
        content.addSubview(telemetryLabel)

        gpsLabel.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
        gpsLabel.textColor = .labelColor
        gpsLabel.frame = NSRect(x: 18, y: 86, width: 352, height: 18)
        content.addSubview(gpsLabel)

        healthLabel.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
        healthLabel.textColor = .labelColor
        healthLabel.frame = NSRect(x: 18, y: 60, width: 352, height: 18)
        content.addSubview(healthLabel)

        metaLabel.font = .monospacedSystemFont(ofSize: 11, weight: .regular)
        metaLabel.textColor = .tertiaryLabelColor
        metaLabel.frame = NSRect(x: 18, y: 210, width: 352, height: 18)
        content.addSubview(metaLabel)

        refreshButton.target = self
        refreshButton.action = #selector(refreshNow)
        refreshButton.bezelStyle = .rounded
        refreshButton.frame = NSRect(x: 18, y: 18, width: 116, height: 28)
        content.addSubview(refreshButton)

        settingsButton.target = self
        settingsButton.action = #selector(showIntervalSettings)
        settingsButton.bezelStyle = .rounded
        settingsButton.frame = NSRect(x: 144, y: 18, width: 76, height: 28)
        content.addSubview(settingsButton)

        authButton.target = self
        authButton.action = #selector(showLoginWindow)
        authButton.bezelStyle = .rounded
        authButton.frame = NSRect(x: 230, y: 18, width: 68, height: 28)
        content.addSubview(authButton)

        let quitButton = NSButton(title: "退出", target: self, action: #selector(quit))
        quitButton.bezelStyle = .rounded
        quitButton.frame = NSRect(x: 308, y: 18, width: 60, height: 28)
        content.addSubview(quitButton)
    }

    private func buildLoginWindow() {
        let width: CGFloat = 430
        let height: CGFloat = 306
        let rect = NSRect(x: 0, y: 0, width: width, height: height)
        loginWindow = NSWindow(contentRect: rect, styleMask: [.titled, .closable], backing: .buffered, defer: false)
        loginWindow?.title = "闪充智行登录与电池配置"
        loginWindow?.isReleasedWhenClosed = false
        loginWindow?.level = .floating

        let content = NSView(frame: rect)
        loginWindow?.contentView = content

        let phoneLabel = NSTextField(labelWithString: "手机号")
        phoneLabel.frame = NSRect(x: 20, y: 248, width: 88, height: 20)
        content.addSubview(phoneLabel)

        phoneField.frame = NSRect(x: 114, y: 242, width: 296, height: 28)
        phoneField.placeholderString = "请输入手机号"
        phoneField.stringValue = UserDefaults.standard.string(forKey: phoneDefaultsKey) ??
            ProcessInfo.processInfo.environment["SCZX_PHONE"] ?? ""
        content.addSubview(phoneField)

        let codeLabel = NSTextField(labelWithString: "验证码")
        codeLabel.frame = NSRect(x: 20, y: 206, width: 88, height: 20)
        content.addSubview(codeLabel)

        codeField.frame = NSRect(x: 114, y: 200, width: 296, height: 28)
        codeField.placeholderString = "输入短信验证码"
        content.addSubview(codeField)

        let batteryCodeLabel = NSTextField(labelWithString: "电池编码")
        batteryCodeLabel.frame = NSRect(x: 20, y: 164, width: 88, height: 20)
        content.addSubview(batteryCodeLabel)

        batteryCodeField.frame = NSRect(x: 114, y: 158, width: 296, height: 28)
        batteryCodeField.placeholderString = defaultBatteryCode
        content.addSubview(batteryCodeField)

        let bmsSnLabel = NSTextField(labelWithString: "BMS编码")
        bmsSnLabel.frame = NSRect(x: 20, y: 122, width: 88, height: 20)
        content.addSubview(bmsSnLabel)

        bmsSnField.frame = NSRect(x: 114, y: 116, width: 296, height: 28)
        bmsSnField.placeholderString = "可留空，自动解析"
        content.addSubview(bmsSnField)

        sendCodeButton.target = self
        sendCodeButton.action = #selector(sendLoginCode)
        sendCodeButton.bezelStyle = .rounded
        sendCodeButton.frame = NSRect(x: 20, y: 68, width: 122, height: 30)
        content.addSubview(sendCodeButton)

        saveConfigButton.target = self
        saveConfigButton.action = #selector(saveBatteryConfig)
        saveConfigButton.bezelStyle = .rounded
        saveConfigButton.frame = NSRect(x: 154, y: 68, width: 112, height: 30)
        content.addSubview(saveConfigButton)

        loginSubmitButton.target = self
        loginSubmitButton.action = #selector(submitLogin)
        loginSubmitButton.bezelStyle = .rounded
        loginSubmitButton.frame = NSRect(x: 278, y: 68, width: 132, height: 30)
        content.addSubview(loginSubmitButton)

        loginStatusLabel.frame = NSRect(x: 20, y: 24, width: 390, height: 24)
        loginStatusLabel.textColor = .secondaryLabelColor
        content.addSubview(loginStatusLabel)
    }

    @objc private func showPanel() {
        panel.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    @objc private func showLoginWindow() {
        showPanel()
        syncConfigFields()
        loginStatusLabel.stringValue = hasValidToken ? "已保存 Token，可直接刷新电量" : "需要登录后才能请求真实后端"
        loginWindow?.center()
        loginWindow?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    @objc private func refreshNow() {
        if !hasValidToken {
            showLoginWindow()
            return
        }
        Task { await refresh() }
    }

    @objc private func showIntervalSettings() {
        showPanel()

        let alert = NSAlert()
        alert.messageText = "设置自动更新时间"
        alert.informativeText = "请输入自动刷新间隔（秒）。最小 15 秒，建议 60 秒。"
        alert.alertStyle = .informational
        alert.addButton(withTitle: "保存")
        alert.addButton(withTitle: "取消")

        let input = NSTextField(frame: NSRect(x: 0, y: 0, width: 220, height: 24))
        input.stringValue = "\(pollSeconds)"
        input.placeholderString = "60"
        alert.accessoryView = input

        let result = alert.runModal()
        guard result == .alertFirstButtonReturn else { return }

        let seconds = Int(input.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)) ?? pollSeconds
        setPollSeconds(seconds)
    }

    @objc private func quit() {
        NSApp.terminate(nil)
    }

    @MainActor
    @objc private func sendLoginCode() {
        let phone = phoneField.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !phone.isEmpty else {
            loginStatusLabel.stringValue = "请先填写手机号"
            return
        }
        applyConfigFields()
        persistConfigOnly()
        UserDefaults.standard.set(phone, forKey: phoneDefaultsKey)
        setAuthLoading(true, message: "正在发送验证码...")
        Task {
            do {
                try await authClient?.sendCode(phone: phone)
                await MainActor.run { setAuthLoading(false, message: "验证码已发送，请查看短信") }
            } catch {
                await MainActor.run { setAuthLoading(false, message: error.localizedDescription) }
            }
        }
    }

    @MainActor
    @objc private func submitLogin() {
        let phone = phoneField.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
        let code = codeField.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !phone.isEmpty else {
            loginStatusLabel.stringValue = "请先填写手机号"
            return
        }
        guard !code.isEmpty else {
            loginStatusLabel.stringValue = "请输入短信验证码"
            return
        }
        applyConfigFields()
        persistConfigOnly()
        UserDefaults.standard.set(phone, forKey: phoneDefaultsKey)
        setAuthLoading(true, message: "正在登录并保存 Token...")
        Task {
            do {
                let token = try await authClient?.login(phone: phone, code: code) ?? ""
                try saveToken(token)
                await MainActor.run {
                    hasValidToken = true
                    refreshClient()
                    codeField.stringValue = ""
                    loginStatusLabel.stringValue = "Token 已保存，正在刷新电量"
                    loginWindow?.orderOut(nil)
                    Task { await refresh() }
                }
            } catch {
                await MainActor.run { setAuthLoading(false, message: error.localizedDescription) }
            }
        }
    }

    @MainActor
    @objc private func saveBatteryConfig() {
        applyConfigFields()
        do {
            try saveConfig(config, path: configPath)
            loginStatusLabel.stringValue = "配置已保存: \(displayPath(configPath))"
            if hasValidToken {
                Task { await refresh() }
            }
        } catch {
            loginStatusLabel.stringValue = error.localizedDescription
        }
    }

    private func refreshClient() {
        client = SCZXClient(config: config)
        authClient = SCZXAuthClient(baseUrl: config.baseUrl)
        hasValidToken = !config.token.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
            !config.token.contains("PASTE_YOUR_APP_TOKEN_HERE")
        authButton.title = hasValidToken ? "账号" : "登录"
        metaLabel.stringValue = config.batteryCode
    }

    private func saveToken(_ token: String) throws {
        config.token = token
        config.baseUrl = config.baseUrl.isEmpty ? defaultBaseUrl : config.baseUrl
        config.batteryCode = config.batteryCode.isEmpty ? defaultBatteryCode : config.batteryCode
        try saveConfig(config, path: configPath)
    }

    private func syncConfigFields() {
        batteryCodeField.stringValue = config.batteryCode.isEmpty ? defaultBatteryCode : config.batteryCode
        bmsSnField.stringValue = config.bmsSn ?? ""
    }

    private func applyConfigFields() {
        let batteryCode = batteryCodeField.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
        let bmsSn = bmsSnField.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
        config.baseUrl = config.baseUrl.isEmpty ? defaultBaseUrl : config.baseUrl
        config.batteryCode = batteryCode.isEmpty ? defaultBatteryCode : batteryCode
        config.bmsSn = bmsSn
        refreshClient()
    }

    private func persistConfigOnly() {
        do {
            try saveConfig(config, path: configPath)
        } catch {
            loginStatusLabel.stringValue = error.localizedDescription
        }
    }

    @MainActor
    private func setAuthLoading(_ loading: Bool, message: String) {
        sendCodeButton.isEnabled = !loading
        saveConfigButton.isEnabled = !loading
        loginSubmitButton.isEnabled = !loading
        sendCodeButton.title = loading ? "处理中..." : "获取验证码"
        saveConfigButton.title = loading ? "请稍候..." : "保存配置"
        loginSubmitButton.title = loading ? "请稍候..." : "保存 Token"
        loginStatusLabel.stringValue = message
    }

    private func loadPollSeconds(configDefault: Int?) -> Int {
        if let saved = UserDefaults.standard.object(forKey: pollSecondsDefaultsKey) as? Int {
            return max(saved, 15)
        }
        return max(configDefault ?? 60, 15)
    }

    private func setPollSeconds(_ seconds: Int) {
        pollSeconds = min(max(seconds, 15), 3600)
        UserDefaults.standard.set(pollSeconds, forKey: pollSecondsDefaultsKey)
        updateIntervalLabel()
        scheduleTimer()
    }

    private func updateIntervalLabel() {
        intervalLabel.stringValue = "API刷新 \(pollSeconds) 秒"
    }

    private func scheduleTimer() {
        timer?.invalidate()
        let nextTimer = Timer(timeInterval: TimeInterval(pollSeconds), repeats: true) { [weak self] _ in
            Task { await self?.refresh() }
        }
        timer = nextTimer
        RunLoop.main.add(nextTimer, forMode: .common)
    }

    @MainActor
    private func setLoading(_ loading: Bool) {
        refreshButton.isEnabled = !loading
        refreshButton.title = loading ? "刷新中..." : "查看电量"
    }

    private func refresh() async {
        await setLoading(true)
        defer { Task { await setLoading(false) } }
        guard let client else { return }
        do {
            let snapshot = try await client.fetchSnapshot()
            await MainActor.run {
                socLabel.stringValue = snapshot.soc.map { "\(Int($0.rounded()))%" } ?? "--%"
                socLabel.textColor = (snapshot.soc ?? 100) <= 15 ? .systemOrange : .systemGreen
                let range = fmt(snapshot.remainingRange, suffix: " km", digits: 1)
                let temp = fmt(snapshot.maxT, suffix: " ℃", digits: 0)
                let diff = fmt(snapshot.vcellMaxVolDiff, suffix: " V", digits: 3)
                detailLabel.stringValue = "\(snapshot.status ?? "--")\n续航 \(range)\n压差 \(diff)"
                telemetryLabel.stringValue = "总压 \(fmt(snapshot.totalV, suffix: "V", digits: 1))  电流 \(fmt(snapshot.currentA, suffix: "A", digits: 1))  温度 \(temp)"
                gpsLabel.stringValue = "GPS \(gpsText(lat: snapshot.lat, lng: snapshot.lng))"
                healthLabel.stringValue = "SOH \(fmt(snapshot.soh, suffix: "%", digits: 0))  循环 \(fmt(snapshot.cycles, digits: 0))  信号 \(fmt(snapshot.rssi, digits: 0))"
                let time = snapshot.uploadTime ?? DateFormatter.localizedString(from: Date(), dateStyle: .none, timeStyle: .medium)
                metaLabel.stringValue = "\(snapshot.batteryCode)  BMS \(snapshot.bmsSn)  更新 \(time)"
            }
        } catch {
            await MainActor.run { showError(error.localizedDescription) }
        }
    }

    private func showError(_ message: String) {
        socLabel.stringValue = "--%"
        socLabel.textColor = .systemRed
        detailLabel.stringValue = message
        telemetryLabel.stringValue = "电压 --  电流 --  温度 --"
        gpsLabel.stringValue = "GPS --"
        healthLabel.stringValue = "SOH --  循环 --  信号 --"
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.run()
