//
//  LCShortcutsManager.swift
//  LiveContainerSwiftUI
//
//  Siri shortcuts, widgets, and Shortcuts app integration
//

import Foundation
import Intents

@available(iOS 16.0, *)
@available(iOS 16.0, *)
class LCShortcutsManager: ObservableObject {
    static let shared = LCShortcutsManager()

    // Donate a Siri shortcut for launching an app
    func donateLaunchShortcut(for appName: String, bundleId: String) {
        let intent = INStartWorkoutIntent()
        let interaction = INInteraction(intent: intent, response: nil)
        interaction.donate { error in
            if let error = error {
                print("Failed to donate shortcut: \(error)")
            }
        }
    }

    // Register all apps for Siri suggestions
    func registerAllShortcuts(apps: [(name: String, bundleId: String)]) {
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

    // Clear all donated shortcuts
    func clearAllShortcuts() {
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
