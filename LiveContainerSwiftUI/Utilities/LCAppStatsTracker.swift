//
//  LCAppStatsTracker.swift
//  LiveContainerSwiftUI
//
//  Usage statistics tracking for per-app launch metrics
//

import Foundation

class LCAppStatsTracker {
    static let shared = LCAppStatsTracker()
    private let statsKey = "LCAppUsageStats"
    private var statsCache: [String: LCAppUsageStats] = [:]

    private init() {
        loadStats()
    }

    private func loadStats() {
        guard let data = UserDefaults.standard.data(forKey: statsKey),
              let decoded = try? JSONDecoder().decode([String: LCAppUsageStats].self, from: data) else {
            return
        }
        statsCache = decoded
    }

    private func saveStats() {
        guard let encoded = try? JSONEncoder().encode(statsCache) else { return }
        UserDefaults.standard.set(encoded, forKey: statsKey)
    }

    func recordLaunch(for bundleId: String, appName: String) {
        var stats = statsCache[bundleId] ?? LCAppUsageStats()
        stats.launchCount += 1
        stats.lastLaunchDate = Date()
        if stats.firstLaunchDate == nil {
            stats.firstLaunchDate = Date()
        }
        statsCache[bundleId] = stats
        saveStats()
    }

    func recordLaunchTime(for bundleId: String, duration: TimeInterval) {
        var stats = statsCache[bundleId] ?? LCAppUsageStats()
        stats.totalLaunchTime += duration
        statsCache[bundleId] = stats
        saveStats()
    }

    func recordCrash(for bundleId: String, appName: String, reason: String, stackTrace: String) {
        var stats = statsCache[bundleId] ?? LCAppUsageStats()
        stats.crashCount += 1
        stats.lastCrashDate = Date()
        statsCache[bundleId] = stats
        saveStats()

        // Also save crash log
        var logs = loadCrashLogs()
        logs.append(LCAppCrashLog(
            appBundleId: bundleId,
            appName: appName,
            crashDate: Date(),
            crashReason: reason,
            stackTrace: stackTrace
        ))
        saveCrashLogs(logs)
    }

    func stats(for bundleId: String) -> LCAppUsageStats {
        return statsCache[bundleId] ?? LCAppUsageStats()
    }

    func allStats() -> [LCAppUsageStats] {
        return Array(statsCache.values)
    }

    func resetStats(for bundleId: String) {
        statsCache.removeValue(forKey: bundleId)
        saveStats()
    }

    // MARK: - Crash Logs
    private let crashLogsKey = "LCAppCrashLogs"

    private func loadCrashLogs() -> [LCAppCrashLog] {
        guard let data = UserDefaults.standard.data(forKey: crashLogsKey),
              let decoded = try? JSONDecoder().decode([LCAppCrashLog].self, from: data) else {
            return []
        }
        return decoded
    }

    private func saveCrashLogs(_ logs: [LCAppCrashLog]) {
        guard let encoded = try? JSONEncoder().encode(logs) else { return }
        UserDefaults.standard.set(encoded, forKey: crashLogsKey)
    }

    func crashLogs(for bundleId: String) -> [LCAppCrashLog] {
        return loadCrashLogs().filter { $0.appBundleId == bundleId }
    }

    func clearCrashLogs() {
        UserDefaults.standard.removeObject(forKey: crashLogsKey)
    }
}
