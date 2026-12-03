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
                Toggle("Skip Code Signing", isOn: $app.uiFeatureSet.dontSign)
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
                    Button("Donate Siri Shortcut") {
                        LCShortcutsManager.shared.donateLaunchShortcut(
                            for: app.appInfo.displayName(),
                            bundleId: app.appInfo.bundleIdentifier() ?? ""
                        )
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
            
            // MARK: - Media & Input (Features 51-55)
            Section("Media & Input") {
                HStack {
                    Text("Max Volume %")
                    Spacer()
                    Slider(value: Binding(
                        get: { Double(app.uiFeatureSet.volumeLimitPercent) },
                        set: { app.uiFeatureSet.volumeLimitPercent = Int($0) }
                    ), in: 0...100, step: 10)
                    Text("\(app.uiFeatureSet.volumeLimitPercent)%")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .frame(width: 30)
                }
                
                Toggle("Rotation Lock", isOn: $app.uiFeatureSet.rotationLock)
                Toggle("Haptic Feedback", isOn: $app.uiFeatureSet.hapticFeedbackEnabled)
                
                HStack {
                    Text("Max Brightness %")
                    Spacer()
                    Slider(value: Binding(
                        get: { Double(app.uiFeatureSet.brightnessLimitPercent) },
                        set: { app.uiFeatureSet.brightnessLimitPercent = Int($0) }
                    ), in: 0...100, step: 10)
                    Text("\(app.uiFeatureSet.brightnessLimitPercent)%")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .frame(width: 30)
                }
                
                Toggle("Ad Blocking", isOn: $app.uiFeatureSet.adBlockingEnabled)
            }
            
            // MARK: - Privacy & Network (Features 56-60)
            Section("Privacy & Network") {
                Toggle("Location Spoofing", isOn: $app.uiFeatureSet.locationSpoofingEnabled)
                Toggle("VPN Enabled", isOn: $app.uiFeatureSet.vpnEnabled)
                Toggle("Analytics Blocking", isOn: $app.uiFeatureSet.analyticsBlockingEnabled)
                Toggle("Block In-App Purchases", isOn: $app.uiFeatureSet.inAppPurchaseBlocked)
                Toggle("Network Proxy", isOn: $app.uiFeatureSet.proxyEnabled)
            }
            
            // MARK: - Lifecycle & Cloning (Features 61-65)
            Section("Lifecycle & Cloning") {
                Toggle("Auto-Launch on Boot", isOn: $app.uiFeatureSet.autoLaunchEnabled)
                
                HStack {
                    Text("Usage Time Limit (min)")
                    Spacer()
                    TextField("0 = unlimited", text: Binding(
                        get: { app.uiFeatureSet.usageTimeLimitMinutes == 0 ? "" : "\(app.uiFeatureSet.usageTimeLimitMinutes)" },
                        set: { app.uiFeatureSet.usageTimeLimitMinutes = Int($0) ?? 0 }
                    ))
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.trailing)
                }
                
                Toggle("App Cloning", isOn: $app.uiFeatureSet.appCloningEnabled)
                Toggle("Custom App Icon", isOn: $app.uiFeatureSet.customAppIconEnabled)
                
                if app.uiFeatureSet.customAppIconEnabled {
                    ColorPicker("App Tint Color", selection: Binding(
                        get: {
                            if app.uiFeatureSet.appTintColor.isEmpty {
                                return Color.blue
                            }
                            return Color(hex: app.uiFeatureSet.appTintColor) ?? .blue
                        },
                        set: { newColor in
                            app.uiFeatureSet.appTintColor = newColor.toHex() ?? ""
                        }
                    ))
                }
                
                DatePicker("App Expiration Date", selection: Binding(
                    get: { app.uiFeatureSet.appExpirationDate ?? Date.distantFuture },
                    set: { app.uiFeatureSet.appExpirationDate = $0 }
                ), displayedComponents: .date)
            }
            
            // MARK: - App Clips & App Store (Features 66-70)
            Section("App Clips & Store") {
                Toggle("Auto-Create App Clips", isOn: $app.uiFeatureSet.appClipsAutoCreateEnabled)
                Toggle("Disable Analytics", isOn: $app.uiFeatureSet.analyticsDisableEnabled)
                Toggle("Background App Refresh", isOn: $app.uiFeatureSet.backgroundAppRefreshEnabled)
                Toggle("Always Allow Location", isOn: $app.uiFeatureSet.locationAlwaysAllowEnabled)
                Toggle("Notification Permission", isOn: $app.uiFeatureSet.notificationPermissionEnabled)
            }
            
            // MARK: - Siri & Data (Features 71-75)
            Section("Siri & Data") {
                Toggle("Siri & Search Integration", isOn: $app.uiFeatureSet.siriSearchIntegrationEnabled)
                Toggle("Low Data Mode", isOn: $app.uiFeatureSet.lowDataModeEnabled)
                Toggle("Energy Saver Mode", isOn: $app.uiFeatureSet.energySaverModeEnabled)
                Toggle("File Access Control", isOn: $app.uiFeatureSet.fileAccessControlEnabled)
                Toggle("Per-App Mic Control", isOn: $app.uiFeatureSet.microphoneAccessPerAppEnabled)
            }
            
            // MARK: - System & Sync (Features 76-80)
            Section("System & Sync") {
                Toggle("Screen Time Limits", isOn: $app.uiFeatureSet.screenTimeLimitsEnabled)
                Toggle("App Group Sync", isOn: $app.uiFeatureSet.appGroupSyncEnabled)
                Toggle("Keychain Sync", isOn: $app.uiFeatureSet.keychainSyncEnabled)
                Toggle("iCloud Sync", isOn: $app.uiFeatureSet.iCloudSyncEnabled)
                Toggle("ATS Bypass", isOn: $app.uiFeatureSet.atsBypassEnabled)
            }
        }
        .navigationTitle("Features")
        .navigationBarTitleDisplayMode(.inline)
    }
}
