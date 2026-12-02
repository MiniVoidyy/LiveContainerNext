//
//  LCShortcutsManager.swift
//  LiveContainerSwiftUI
//
//  Siri shortcuts, widgets, and Shortcuts app integration
//

import Foundation

@available(iOS 16.0, *)
class LCShortcutsManager: ObservableObject {
    static let shared = LCShortcutsManager()

    // Donate a Siri shortcut for launching an app
    func donateLaunchShortcut(for appName: String, bundleId: String) {
        // Siri shortcut donation via INInteraction requires Intents framework
        // and an Intent Definition file. Placeholder for future implementation.
        print("Donating shortcut for \(appName) (\(bundleId))")
    }

    // Register all apps for Siri suggestions
    func registerAllShortcuts(apps: [(name: String, bundleId: String)]) {
        print("Registering \(apps.count) shortcuts")
    }

    // Clear all donated shortcuts
    func clearAllShortcuts() {
        print("Clearing all shortcuts")
    }
}

// MARK: - Widget Configuration
struct LCWidgetConfig: Codable {
    var widgetSize: String = "medium"
    var showAppCount: Bool = true
    var showRecentApps: Bool = true
    var selectedCategory: String = "all"
    var refreshInterval: Int = 30
}

// MARK: - Share Extension Target
struct LCShareExtensionConfig: Codable {
    var enabled: Bool = false
    var allowedUTIs: [String] = ["public.item", "public.image", "public.movie", "public.audio"]
    var maxFileSizeMB: Int = 100
}
