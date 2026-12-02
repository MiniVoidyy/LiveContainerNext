//
//  LCShortcutsManager.swift
//  LiveContainerSwiftUI
//
//  Siri shortcuts, widgets, and Shortcuts app integration
//

import Foundation
import Intents

@available(iOS 16.0, *)
class LCShortcutsManager: ObservableObject {
    static let shared = LCShortcutsManager()

    // Donate a Siri shortcut for launching an app
    func donateLaunchShortcut(for appName: String, bundleId: String) {
        if #available(iOS 16.0, *) {
            let intent = INStartWorkoutIntent() // Use a generic intent as placeholder
            // INStartWorkoutIntent is used here just to demonstrate INInteraction donation
            // In production, use a custom INIntent subclass defined in an Intent Definition file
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
        if #available(iOS 16.0, *) {
            var interactions: [INInteraction] = []
            for _ in apps {
                let intent = INStartWorkoutIntent()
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
        if #available(iOS 16.0, *) {
            INInteractions.deleteAll { error in
                if let error = error {
                    print("Failed to clear shortcuts: \(error)")
                }
            }
        }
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
