//
//  LCAppFeatureSettingsView.swift
//  LiveContainerSwiftUI
//
//  Per-app feature toggles: security, performance, integration, debug (Features 21-50)
//

import SwiftUI

struct LCAppFeatureSettingsView: View {
    @ObservedObject var app: LCAppModel
    @EnvironmentObject private var sharedModel: SharedModel
    
    @State private var showingSecurityAlert = false
    @State private var passcodeInput = ""
    
    var body: some View {
        Form {
            // MARK: - Security (Features 21-30)
            Section("Security") {
                Toggle("Require Passcode", isOn: $app.uiFeatureSet.requirePasscode)
                Toggle("Require Biometric (FaceID/TouchID)", isOn: $app.uiFeatureSet.requireBiometric)
                
                if app.uiFeatureSet.requirePasscode || app.uiFeatureSet.requireBiometric {
                    HStack {
                        Text("Auto-lock after")
                        Spacer()
                        Picker("", selection: $app.uiFeatureSet.autoLockMinutes) {
                            Text("Disabled").tag(0)
                            Text("1 minute").tag(1)
                            Text("5 minutes").tag(5)
                            Text("15 minutes").tag(15)
                            Text("30 minutes").tag(30)
                            Text("1 hour").tag(60)
                        }
                        .pickerStyle(.menu)
                    }
                }
                
                Toggle("Hide from App List", isOn: $app.uiFeatureSet.hideFromList)
                Toggle("Fake Crash on Launch", isOn: $app.uiFeatureSet.fakeCrashEnabled)
                
                Divider()
                
                Toggle("Network Access", isOn: $app.uiFeatureSet.networkAccessAllowed)
                Toggle("Location Access", isOn: $app.uiFeatureSet.locationAccessAllowed)
                Toggle("Camera Access", isOn: $app.uiFeatureSet.cameraAccessAllowed)
                Toggle("Microphone Access", isOn: $app.uiFeatureSet.microphoneAccessAllowed)
                Toggle("Contacts Access", isOn: $app.uiFeatureSet.contactsAccessAllowed)
                Toggle("Data Encryption", isOn: $app.uiFeatureSet.dataEncryptionEnabled)
            }
            
            // MARK: - Performance (Features 31-35)
            Section("Performance") {
                Toggle("App Hibernation", isOn: $app.uiFeatureSet.hibernationEnabled)
                
                HStack {
                    Text("Memory Limit (MB)")
                    Spacer()
                    TextField("0 = none", text: Binding(
                        get: { app.uiFeatureSet.memoryLimitMB == 0 ? "" : "\(app.uiFeatureSet.memoryLimitMB)" },
                        set: { app.uiFeatureSet.memoryLimitMB = Int($0) ?? 0 }
                    ))
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.trailing)
                }
                
                Picker("CPU Priority", selection: $app.uiFeatureSet.cpuPriority) {
                    Text("Low").tag(0)
                    Text("Normal").tag(1)
                    Text("High").tag(2)
                }
                
                Toggle("Battery Optimization", isOn: $app.uiFeatureSet.batteryOptimization)
                Toggle("Launch Time Tracking", isOn: $app.uiFeatureSet.launchTimeTracking)
            }
            
            // MARK: - Integration (Features 36-40)
            Section("Integration") {
                Toggle("Siri Shortcut", isOn: $app.uiFeatureSet.siriShortcutEnabled)
                Toggle("Widget Support", isOn: $app.uiFeatureSet.widgetEnabled)
                Toggle("Share Extension Target", isOn: $app.uiFeatureSet.shareExtensionTarget)
                Toggle("URL Scheme Handler", isOn: $app.uiFeatureSet.urlSchemeHandler)
                Toggle("Shortcuts App Integration", isOn: $app.uiFeatureSet.shortcutsAppIntegration)
                
                if app.uiFeatureSet.siriShortcutEnabled {
                    if #available(iOS 16.0, *) {
                        Button("Donate Siri Shortcut") {
                            LCShortcutsManager.shared.donateLaunchShortcut(
                                for: app.appInfo.displayName(),
                                bundleId: app.appInfo.bundleIdentifier() ?? ""
                            )
                        }
                    }
                }
            }
            
            // MARK: - Developer / Debug (Features 41-50)
            Section("Developer / Debug") {
                Toggle("Crash Logs", isOn: $app.uiFeatureSet.crashLogsEnabled)
                Toggle("Console Logs", isOn: $app.uiFeatureSet.consoleLogsEnabled)
                Toggle("Sandbox File Browser", isOn: $app.uiFeatureSet.sandboxFileBrowser)
                Toggle("Keychain Viewer", isOn: $app.uiFeatureSet.keychainViewerEnabled)
                Toggle("Preferences Editor", isOn: $app.uiFeatureSet.preferencesEditorEnabled)
                Toggle("Entitlements Viewer", isOn: $app.uiFeatureSet.entitlementsViewerEnabled)
                Toggle("Framework Dependency Viewer", isOn: $app.uiFeatureSet.frameworkDependencyViewer)
                Toggle("App Binary Info", isOn: $app.uiFeatureSet.appBinaryInfoEnabled)
                Toggle("Signature Verification", isOn: $app.uiFeatureSet.signatureVerification)
                Toggle("Developer Mode", isOn: $app.uiFeatureSet.developerMode)
            }
        }
        .navigationTitle("Features")
        .navigationBarTitleDisplayMode(.inline)
    }
}
