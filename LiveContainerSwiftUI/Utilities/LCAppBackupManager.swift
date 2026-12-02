//
//  LCAppBackupManager.swift
//  LiveContainerSwiftUI
//
//  App backup and restore functionality
//

import Foundation
import SwiftUI

class LCAppBackupManager: ObservableObject {
    static let shared = LCAppBackupManager()
    @Published var backups: [LCAppBackupRecord] = []
    @Published var backupProgress: Double = 0
    @Published var isBackingUp = false
    @Published var backupError: String? = nil

    private let backupsKey = "LCAppBackups"
    private let backupRoot: URL = {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let backupDir = docs.appendingPathComponent("Backups")
        try? FileManager.default.createDirectory(at: backupDir, withIntermediateDirectories: true)
        return backupDir
    }()

    private init() {
        loadBackups()
    }

    private func loadBackups() {
        guard let data = UserDefaults.standard.data(forKey: backupsKey),
              let decoded = try? JSONDecoder().decode([LCAppBackupRecord].self, from: data) else {
            return
        }
        backups = decoded.sorted { $0.backupDate > $1.backupDate }
    }

    private func saveBackups() {
        guard let encoded = try? JSONEncoder().encode(backups) else { return }
        UserDefaults.standard.set(encoded, forKey: backupsKey)
    }

    func backup(appBundleId: String, appName: String, includesData: Bool, includesSettings: Bool) {
        isBackingUp = true
        backupProgress = 0

        let backupId = UUID().uuidString
        let backupDir = backupRoot.appendingPathComponent(backupId)
        try? FileManager.default.createDirectory(at: backupDir, withIntermediateDirectories: true)

        var sizeBytes: Int64 = 0

        // Backup app bundle
        if let appPath = findAppPath(bundleId: appBundleId) {
            let dest = backupDir.appendingPathComponent("\(appBundleId).app")
            try? FileManager.default.copyItem(at: appPath, to: dest)
            if let attrs = try? FileManager.default.attributesOfItem(atPath: dest.path),
               let size = attrs[.size] as? Int64 {
                sizeBytes += size
            }
        }

        // Backup app data container
        if includesData {
            if let dataPath = findDataPath(bundleId: appBundleId) {
                let dest = backupDir.appendingPathComponent("Data")
                try? FileManager.default.copyItem(at: dataPath, to: dest)
                if let size = directorySize(at: dest) {
                    sizeBytes += size
                }
            }
        }

        // Backup settings
        if includesSettings {
            let settings = exportAppSettings(bundleId: appBundleId)
            let settingsFile = backupDir.appendingPathComponent("settings.json")
            try? settings.write(to: settingsFile, atomically: true, encoding: .utf8)
            sizeBytes += Int64(settings.utf8.count)
        }

        let record = LCAppBackupRecord(
            appBundleId: appBundleId,
            appName: appName,
            backupDate: Date(),
            backupPath: backupDir.path,
            includesData: includesData,
            includesSettings: includesSettings,
            sizeBytes: sizeBytes
        )
        backups.insert(record, at: 0)
        saveBackups()

        backupProgress = 1.0
        isBackingUp = false
    }

    func restore(from record: LCAppBackupRecord, overwrite: Bool = false) {
        guard let appPath = findAppPath(bundleId: record.appBundleId) else { return }
        let backupDir = URL(fileURLWithPath: record.backupPath)

        // Restore app bundle
        if let bundleBackup = backupDir.appendingPathComponent("\(record.appBundleId).app") as URL?,
           FileManager.default.fileExists(atPath: bundleBackup.path) {
            if overwrite || !FileManager.default.fileExists(atPath: appPath.path) {
                try? FileManager.default.removeItem(at: appPath)
                try? FileManager.default.copyItem(at: bundleBackup, to: appPath)
            }
        }

        // Restore data
        if record.includesData {
            if let dataBackup = backupDir.appendingPathComponent("Data") as URL?,
               let dataPath = findDataPath(bundleId: record.appBundleId) {
                try? FileManager.default.removeItem(at: dataPath)
                try? FileManager.default.copyItem(at: dataBackup, to: dataPath)
            }
        }

        // Restore settings
        if record.includesSettings {
            let settingsFile = backupDir.appendingPathComponent("settings.json")
            if FileManager.default.fileExists(atPath: settingsFile.path),
               let settings = try? String(contentsOf: settingsFile) {
                importAppSettings(bundleId: record.appBundleId, settings: settings)
            }
        }
    }

    func deleteBackup(_ record: LCAppBackupRecord) {
        try? FileManager.default.removeItem(atPath: record.backupPath)
        backups.removeAll { $0.id == record.id }
        saveBackups()
    }

    func exportAppSettings(bundleId: String) -> String {
        let defaults = UserDefaults.standard
        var settings: [String: Any] = [:]
        // Export relevant keys prefixed with bundleId
        for key in defaults.dictionaryRepresentation().keys {
            if key.hasPrefix("\(bundleId).") {
                settings[key] = defaults.object(forKey: key)
            }
        }
        if let json = try? JSONSerialization.data(withJSONObject: settings, options: .prettyPrinted),
           let str = String(data: json, encoding: .utf8) {
            return str
        }
        return "{}"
    }

    func importAppSettings(bundleId: String, settings: String) {
        guard let data = settings.data(using: .utf8),
              let dict = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            return
        }
        let defaults = UserDefaults.standard
        for (key, value) in dict {
            defaults.set(value, forKey: key)
        }
    }

    private func findAppPath(bundleId: String) -> URL? {
        // Search in bundle path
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

    private func findDataPath(bundleId: String) -> URL? {
        let dataPath = LCPath.dataPath
        let fm = FileManager.default
        if let dirs = try? fm.contentsOfDirectory(atPath: dataPath.path) {
            for dir in dirs where dir == bundleId {
                return dataPath.appendingPathComponent(dir)
            }
        }
        return nil
    }

    private func directorySize(at url: URL) -> Int64? {
        guard let enumerator = FileManager.default.enumerator(at: url, includingPropertiesForKeys: [.fileSizeKey]) else { return nil }
        var size: Int64 = 0
        for case let fileURL as URL in enumerator {
            if let attrs = try? fileURL.resourceValues(forKeys: [.fileSizeKey]) {
                size += Int64(attrs.fileSize ?? 0)
            }
        }
        return size
    }
}
