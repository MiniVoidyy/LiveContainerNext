//
//  LCShortcutsManager.swift
//  LiveContainerSwiftUI
//
//  Siri shortcuts, widgets, and Shortcuts app integration
//

import Foundation
import Intents

class LCShortcutsManager: ObservableObject {
    static let shared = LCShortcutsManager()

    // Donate a Siri shortcut for launching an app
    func donateLaunchShortcut(for appName: String, bundleId: String) {
        if #available(iOS 12.0, *) {
            let intent = LaunchAppIntent()
            intent.appName = appName
            intent.bundleId = bundleId
            intent.suggestedInvocationPhrase = "Launch \(appName) in LiveContainer"

            let interaction = INInteraction(intent: intent, response: nil)
            interaction.donate { error in
                if let error = error {
                    print("Failed to donate shortcut: \(error)")
                }
            }
        }
    }

    // Register all apps for Siri suggestions
    func registerAllShortcuts(apps: [(name: String, bundleId: String)]) {
        if #available(iOS 12.0, *) {
            var interactions: [INInteraction] = []
            for app in apps {
                let intent = LaunchAppIntent()
                intent.appName = app.name
                intent.bundleId = app.bundleId
                intent.suggestedInvocationPhrase = "Launch \(app.name) in LiveContainer"
                interactions.append(INInteraction(intent: intent, response: nil))
            }
            INInteractions.donate(interactions) { error in
                if let error = error {
                    print("Failed to donate shortcuts: \(error)")
                }
            }
        }
    }

    // Clear all donated shortcuts
    func clearAllShortcuts() {
        if #available(iOS 12.0, *) {
            INInteractions.deleteAll { error in
                if let error = error {
                    print("Failed to clear shortcuts: \(error)")
                }
            }
        }
    }
}

// MARK: - Siri Intent
@available(iOS 12.0, *)
class LaunchAppIntent: INObject, INIntent {
    @objc var appName: String?
    @objc var bundleId: String?

    override init() {
        super.init()
    }
}

// MARK: - Widget Configuration
struct LCWidgetConfig: Codable {
    var widgetSize: String = "medium" // small, medium, large
    var showAppCount: Bool = true
    var showRecentApps: Bool = true
    var selectedCategory: String = "all"
    var refreshInterval: Int = 30 // minutes
}

// MARK: - Share Extension Target
struct LCShareExtensionConfig: Codable {
    var enabled: Bool = false
    var allowedUTIs: [String] = ["public.item", "public.image", "public.movie", "public.audio"]
    var maxFileSizeMB: Int = 100
}
