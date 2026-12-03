//
//  LCAppFeatures.swift
//  LiveContainerSwiftUI
//
//  Feature toggles per-app: security, performance, integration, debug
//

import Foundation
import SwiftUI

// MARK: - Per-App Feature Flags
struct LCAppFeatureSet: Codable, Equatable {
    // Security (Features 21-30)
    var requirePasscode: Bool = false
    var requireBiometric: Bool = false
    var autoLockMinutes: Int = 0 // 0 = disabled
    var hideFromList: Bool = false
    var fakeCrashEnabled: Bool = false
    var networkAccessAllowed: Bool = true
    var locationAccessAllowed: Bool = true
    var cameraAccessAllowed: Bool = true
    var microphoneAccessAllowed: Bool = true
    var contactsAccessAllowed: Bool = true
    var dataEncryptionEnabled: Bool = false
    var dontSign: Bool = false // Skip code signing for this app

    // Performance (Features 31-35)
    var hibernationEnabled: Bool = false
    var memoryLimitMB: Int = 0 // 0 = no limit
    var cpuPriority: Int = 1 // 0=low, 1=normal, 2=high
    var batteryOptimization: Bool = false
    var launchTimeTracking: Bool = true

    // Integration (Features 36-40)
    var siriShortcutEnabled: Bool = false
    var widgetEnabled: Bool = false
    var shareExtensionTarget: Bool = false
    var urlSchemeHandler: Bool = false
    var shortcutsAppIntegration: Bool = false

    // Developer/Debug (Features 41-50)
    var crashLogsEnabled: Bool = false
    var consoleLogsEnabled: Bool = false
    var sandboxFileBrowser: Bool = false
    var keychainViewerEnabled: Bool = false
    var preferencesEditorEnabled: Bool = false
    var entitlementsViewerEnabled: Bool = false
    var frameworkDependencyViewer: Bool = false
    var appBinaryInfoEnabled: Bool = false
    var signatureVerification: Bool = false
    var developerMode: Bool = false

    // Media & Input (Features 51-55)
    var volumeLimitPercent: Int = 100 // 0-100, max volume percentage
    var rotationLock: Bool = false // lock screen orientation
    var hapticFeedbackEnabled: Bool = true
    var brightnessLimitPercent: Int = 100 // 0-100, max brightness percentage
    var adBlockingEnabled: Bool = false

    // Privacy & Network (Features 56-60)
    var locationSpoofingEnabled: Bool = false
    var vpnEnabled: Bool = false
    var analyticsBlockingEnabled: Bool = false
    var inAppPurchaseBlocked: Bool = false
    var proxyEnabled: Bool = false

    // Lifecycle & Cloning (Features 61-65)
    var autoLaunchEnabled: Bool = false // auto-launch on boot
    var usageTimeLimitMinutes: Int = 0 // 0 = unlimited, parental controls
    var appCloningEnabled: Bool = false // multiple instances
    var customAppIconEnabled: Bool = false
    var appTintColor: String = "" // hex color
    var appExpirationDate: Date? = nil // app expires after this date

    // App Clips & App Store (Features 66-70)
    var appClipsAutoCreateEnabled: Bool = false // auto-create app clips
    var analyticsDisableEnabled: Bool = false // disable analytics tracking
    var backgroundAppRefreshEnabled: Bool = true // background refresh
    var locationAlwaysAllowEnabled: Bool = false // always allow location
    var notificationPermissionEnabled: Bool = true // notification permission

    // Siri & Data (Features 71-75)
    var siriSearchIntegrationEnabled: Bool = false // Siri & Search
    var lowDataModeEnabled: Bool = false // low data mode
    var energySaverModeEnabled: Bool = false // energy saver
    var fileAccessControlEnabled: Bool = false // file access control
    var microphoneAccessPerAppEnabled: Bool = true // per-app mic control

    // System & Sync (Features 76-80)
    var screenTimeLimitsEnabled: Bool = false // screen time limits
    var appGroupSyncEnabled: Bool = true // app group sync
    var keychainSyncEnabled: Bool = true // keychain sync
    var iCloudSyncEnabled: Bool = true // iCloud sync
    var atsBypassEnabled: Bool = false // app transport security bypass
}

// MARK: - Usage Statistics
struct LCAppUsageStats: Codable, Equatable {
    var launchCount: Int = 0
    var totalLaunchTime: TimeInterval = 0
    var lastLaunchDate: Date? = nil
    var firstLaunchDate: Date? = nil
    var lastCrashDate: Date? = nil
    var crashCount: Int = 0
    var averageLaunchTime: TimeInterval {
        return launchCount > 0 ? totalLaunchTime / Double(launchCount) : 0
    }
}

// MARK: - App Folder / Group
struct LCAppFolder: Codable, Identifiable, Hashable {
    var id: String = UUID().uuidString
    var name: String
    var color: String = "blue"
    var icon: String = "folder"
    var appBundleIds: [String] = []
    var isExpanded: Bool = true

    static let defaultFolders: [LCAppFolder] = [
        LCAppFolder(name: "Games", color: "green", icon: "gamecontroller", appBundleIds: []),
        LCAppFolder(name: "Productivity", color: "blue", icon: "briefcase", appBundleIds: []),
        LCAppFolder(name: "Utilities", color: "orange", icon: "wrench.and.screwdriver", appBundleIds: []),
        LCAppFolder(name: "Social", color: "purple", icon: "bubble.left.and.bubble.right", appBundleIds: []),
        LCAppFolder(name: "Entertainment", color: "red", icon: "tv", appBundleIds: []),
    ]
}

// MARK: - Backup Record
struct LCAppBackupRecord: Codable, Identifiable {
    var id: String = UUID().uuidString
    var appBundleId: String
    var appName: String
    var backupDate: Date
    var backupPath: String
    var includesData: Bool
    var includesSettings: Bool
    var sizeBytes: Int64
}

// MARK: - Bulk Selection State
class LCBulkSelectionState: ObservableObject {
    @Published var isEnabled = false
    @Published var selectedBundleIds: Set<String> = []

    func toggle(_ bundleId: String) {
        if selectedBundleIds.contains(bundleId) {
            selectedBundleIds.remove(bundleId)
        } else {
            selectedBundleIds.insert(bundleId)
        }
    }

    func selectAll(_ bundleIds: [String]) {
        selectedBundleIds = Set(bundleIds)
    }

    func clear() {
        selectedBundleIds.removeAll()
    }

    var count: Int {
        selectedBundleIds.count
    }
}

// MARK: - App-Specific Passcode Store
class LCAppSecurityStore: ObservableObject {
    static let shared = LCAppSecurityStore()
    @Published var lockedApps: Set<String> = [] // bundleIds currently locked
    @Published var pendingUnlock: String? = nil // bundleId awaiting biometric/passcode
    var passcodeHash: String? = nil // stored SHA256 of user passcode

    func isLocked(_ bundleId: String) -> Bool {
        lockedApps.contains(bundleId)
    }

    func lock(_ bundleId: String) {
        lockedApps.insert(bundleId)
    }

    func unlock(_ bundleId: String) {
        lockedApps.remove(bundleId)
    }
}

// MARK: - Crash Log
struct LCAppCrashLog: Codable, Identifiable {
    var id: String = UUID().uuidString
    var appBundleId: String
    var appName: String
    var crashDate: Date
    var crashReason: String
    var stackTrace: String
}

// MARK: - Console Log Entry
struct LCAppConsoleEntry: Codable, Identifiable {
    var id: String = UUID().uuidString
    var appBundleId: String
    var timestamp: Date
    var level: String // debug, info, warning, error
    var message: String
}
