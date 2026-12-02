//
//  LCAppDebugTools.swift
//  LiveContainerSwiftUI
//
//  Developer and debug tools: crash logs, console, file browser, keychain viewer, etc.
//

import Foundation

// MARK: - Sandbox File Entry
struct LCAppSandboxFile: Identifiable, Hashable {
    var id: String { path }
    var path: String
    var name: String
    var isDirectory: Bool
    var size: Int64?
    var modificationDate: Date?
}

// MARK: - Keychain Entry
struct LCAppKeychainEntry: Identifiable, Hashable {
    var id: String { "\(service)-\(account)" }
    var service: String
    var account: String
    var value: String?
    var isPassword: Bool = false
}

// MARK: - Preference Entry
struct LCAppPreferenceEntry: Identifiable, Hashable {
    var id: String { key }
    var key: String
    var value: String
    var type: String // string, number, boolean, date, data
}

// MARK: - Framework Dependency
struct LCAppFrameworkDep: Identifiable, Hashable {
    var id: String { path }
    var name: String
    var path: String
    var version: String?
    var isOptional: Bool = false
}

// MARK: - Binary Info
struct LCAppBinaryInfo {
    var architecture: String
    var bundleIdentifier: String
    var bundleVersion: String
    var bundleShortVersion: String
    var minimumOSVersion: String
    var executableName: String
    var isEncrypted: Bool
    var isSigned: Bool
    var signingIdentity: String?
}

// MARK: - Debug Tools Manager
class LCAppDebugTools: ObservableObject {
    static let shared = LCAppDebugTools()
    @Published var sandboxFiles: [LCAppSandboxFile] = []
    @Published var keychainEntries: [LCAppKeychainEntry] = []
    @Published var preferenceEntries: [LCAppPreferenceEntry] = []
    @Published var frameworkDeps: [LCAppFrameworkDep] = []
    @Published var binaryInfo: LCAppBinaryInfo?
    @Published var consoleLogs: [LCAppConsoleEntry] = []
    @Published var isLoading = false

    private init() {}

    // MARK: - Sandbox File Browser
    func browseSandbox(for bundleId: String, at path: String = "") {
        isLoading = true
        let baseURL = LCPath.dataPath.appendingPathComponent(bundleId)
        let targetURL: URL
        if path.isEmpty {
            targetURL = baseURL
        } else {
            targetURL = baseURL.appendingPathComponent(path)
        }

        do {
            let contents = try FileManager.default.contentsOfDirectory(at: targetURL, includingPropertiesForKeys: [.isDirectoryKey, .fileSizeKey, .contentModificationDateKey])
            sandboxFiles = contents.map { url in
                let attrs = try? url.resourceValues(forKeys: [.isDirectoryKey, .fileSizeKey, .contentModificationDateKey])
                return LCAppSandboxFile(
                    path: url.path,
                    name: url.lastPathComponent,
                    isDirectory: attrs?.isDirectory ?? false,
                    size: attrs?.fileSize.map { Int64($0) },
                    modificationDate: attrs?.contentModificationDate
                )
            }.sorted { !$0.isDirectory && $1.isDirectory ? false : $0.isDirectory && !$1.isDirectory ? true : $0.name < $1.name }
        } catch {
            sandboxFiles = []
        }
        isLoading = false
    }

    // MARK: - Keychain Viewer
    func loadKeychain(for bundleId: String) {
        keychainEntries = []
        // Keychain access is restricted; this is a placeholder for the UI
        // Actual keychain reading requires SecItemCopyMatching with appropriate access group
    }

    // MARK: - Preferences Viewer
    func loadPreferences(for bundleId: String) {
        preferenceEntries = []
        let defaults = UserDefaults.standard
        for key in defaults.dictionaryRepresentation().keys {
            if key.hasPrefix("\(bundleId).") {
                let value = defaults.object(forKey: key)
                let strValue: String
                if let s = value as? String {
                    strValue = s
                } else if let n = value as? NSNumber {
                    strValue = n.stringValue
                } else if let b = value as? Bool {
                    strValue = b ? "true" : "false"
                } else if let d = value as? Date {
                    strValue = d.description
                } else if let data = value as? Data {
                    strValue = data.base64EncodedString()
                } else {
                    strValue = "\(value)"
                }
                preferenceEntries.append(LCAppPreferenceEntry(
                    key: key,
                    value: strValue,
                    type: typeName(of: value)
                ))
            }
        }
    }

    private func typeName(of value: Any) -> String {
        if value is String { return "string" }
        if value is NSNumber { return "number" }
        if value is Bool { return "boolean" }
        if value is Date { return "date" }
        if value is Data { return "data" }
        if value is [Any] { return "array" }
        if value is [String: Any] { return "dictionary" }
        return "unknown"
    }

    // MARK: - Framework Dependencies
    func loadFrameworkDeps(for bundleId: String) {
        frameworkDeps = []
        guard let appPath = findAppPath(bundleId: bundleId),
              let frameworksDir = appPath.appendingPathComponent("Frameworks") as URL?,
              FileManager.default.fileExists(atPath: frameworksDir.path) else {
            return
        }
        do {
            let frameworks = try FileManager.default.contentsOfDirectory(at: frameworksDir, includingPropertiesForKeys: nil)
            for fw in frameworks where fw.pathExtension == "framework" {
                let executable = fw.appendingPathComponent(fw.deletingPathExtension().lastPathComponent)
                frameworkDeps.append(LCAppFrameworkDep(
                    name: fw.deletingPathExtension().lastPathComponent,
                    path: fw.path,
                    version: nil,
                    isOptional: false
                ))
            }
        } catch {}
    }

    // MARK: - Binary Info
    func loadBinaryInfo(for bundleId: String) -> LCAppBinaryInfo? {
        guard let appPath = findAppPath(bundleId: bundleId) else { return nil }
        let executableName = appPath.deletingPathExtension().lastPathComponent
        let executableURL = appPath.appendingPathComponent(executableName)

        var info = LCAppBinaryInfo(
            architecture: "arm64",
            bundleIdentifier: bundleId,
            bundleVersion: "",
            bundleShortVersion: "",
            minimumOSVersion: "",
            executableName: executableName,
            isEncrypted: false,
            isSigned: false,
            signingIdentity: nil
        )

        // Read Info.plist for version info
        if let plistPath = appPath.appendingPathComponent("Info.plist") as URL?,
           let plistData = try? Data(contentsOf: plistPath),
           let plist = try? PropertyListSerialization.propertyList(from: plistData, options: [], format: nil) as? [String: Any] {
            info.bundleVersion = plist["CFBundleVersion"] as? String ?? ""
            info.bundleShortVersion = plist["CFBundleShortVersionString"] as? String ?? ""
            info.minimumOSVersion = plist["MinimumOSVersion"] as? String ?? ""
        }

        binaryInfo = info
        return info
    }

    private func findAppPath(bundleId: String) -> URL? {
        let fm = FileManager.default
        let bundlePath = LCPath.bundlePath
        if let dirs = try? fm.contentsOfDirectory(atPath: bundlePath.path) {
            for dir in dirs {
                let appURL = bundlePath.appendingPathComponent(dir)
                if let info = try? Data(contentsOf: appURL.appendingPathComponent("Info.plist")),
                   let plist = try? PropertyListSerialization.propertyList(from: info, options: [], format: nil) as? [String: Any],
                   plist["CFBundleIdentifier"] as? String == bundleId {
                    return appURL
                }
            }
        }
        return nil
    }

    // MARK: - Console Logs
    func addConsoleEntry(bundleId: String, level: String, message: String) {
        let entry = LCAppConsoleEntry(
            appBundleId: bundleId,
            timestamp: Date(),
            level: level,
            message: message
        )
        consoleLogs.insert(entry, at: 0)
        if consoleLogs.count > 1000 {
            consoleLogs.removeLast(consoleLogs.count - 1000)
        }
    }

    func clearConsoleLogs() {
        consoleLogs.removeAll()
    }
}
