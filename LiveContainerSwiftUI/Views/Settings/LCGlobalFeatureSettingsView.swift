//
//  LCGlobalFeatureSettingsView.swift
//  LiveContainerSwiftUI
//
//  Global feature settings for all 50+ features
//

import SwiftUI

struct LCGlobalFeatureSettingsView: View {
    @EnvironmentObject private var sharedModel: SharedModel
    
    var body: some View {
        Form {
            // MARK: - UI / UX (Features 1-10)
            Section("Appearance") {
                Picker("View Mode", selection: $sharedModel.viewMode) {
                    Text("List").tag("list")
                    Text("Grid").tag("grid")
                }
                
                HStack {
                    Text("Font Size")
                    Spacer()
                    Slider(value: $sharedModel.fontSize, in: 12...24, step: 1) {
                        Text("Font Size")
                    }
                    Text("\(Int(sharedModel.fontSize))")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                
                Toggle("Compact Spacing", isOn: $sharedModel.compactSpacing)
                Toggle("Show App Badges", isOn: $sharedModel.showAppBadges)
            }
            
            // MARK: - App Folders (Feature 3)
            Section("App Folders") {
                ForEach($sharedModel.appFolders) { $folder in
                    HStack {
                        Image(systemName: folder.icon)
                            .foregroundStyle(Color(folder.color))
                        Text(folder.name)
                            .font(.subheadline)
                        Spacer()
                        Text("\(folder.appBundleIds.count) apps")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            
            // MARK: - Security / Passcode (Features 21-24)
            Section("Security") {
                Toggle("Global Passcode", isOn: $sharedModel.globalPasscodeEnabled)
                
                if sharedModel.globalPasscodeEnabled {
                    if sharedModel.globalPasscodeHash == nil {
                        TextField("Set Passcode", text: Binding(
                            get: { "" },
                            set: { newValue in
                                if !newValue.isEmpty {
                                    sharedModel.setPasscode(newValue)
                                }
                            }
                        ))
                    } else {
                        Button("Change Passcode") {
                            // Would show passcode entry UI
                        }
                        Button("Remove Passcode") {
                            sharedModel.removePasscode()
                        }
                        .foregroundStyle(.red)
                    }
                }
                
                Toggle("Biometric Unlock", isOn: $sharedModel.biometricEnabled)
                
                Toggle("Disable Analytics Globally", isOn: $sharedModel.analyticsDisableEnabled)
                
                Toggle("Auto-Install App Clips on App Install", isOn: $sharedModel.appClipsAutoInstallOnAppInstall)
                Toggle("Auto-Delete App Clips on App Delete", isOn: $sharedModel.appClipsAutoDeleteOnAppDelete)
                
                HStack {
                    Text("Auto-lock after")
                    Spacer()
                    Picker("", selection: $sharedModel.autoLockMinutes) {
                        Text("Disabled").tag(0)
                        Text("1 minute").tag(1)
                        Text("5 minutes").tag(5)
                        Text("15 minutes").tag(15)
                        Text("30 minutes").tag(30)
                    }
                    .pickerStyle(.menu)
                }
            }
            
            // MARK: - Integration (Features 36-40)
            Section("System Integration") {
                Toggle("Siri Shortcuts", isOn: Binding(
                    get: { sharedModel.appFeatureSets[""]?.siriShortcutEnabled ?? false },
                    set: { _ in }
                ))
                
                Button("Donate All App Shortcuts") {
                    let apps = sharedModel.apps.map { (name: $0.appInfo.displayName() ?? "", bundleId: $0.appInfo.bundleIdentifier() ?? "") }
                    LCShortcutsManager.shared.registerAllShortcuts(apps: apps)
                }
                
                Button("Clear All Shortcuts") {
                    LCShortcutsManager.shared.clearAllShortcuts()
                }
                .foregroundStyle(.red)
            }
            
            // MARK: - Developer Mode (Feature 50)
            Section("Developer") {
                Toggle("Developer Mode", isOn: Binding(
                    get: { sharedModel.developerMode },
                    set: { sharedModel.developerMode = $0 }
                ))
            }
        }
        .navigationTitle("Feature Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}
