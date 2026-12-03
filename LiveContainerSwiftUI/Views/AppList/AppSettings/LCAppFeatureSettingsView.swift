//
//  LCAppFeatureSettingsView.swift
//  LiveContainerSwiftUI
//
//  Per-app feature toggles: 500 features across all LC fork categories
//

import SwiftUI

struct LCAppFeatureSettingsView: View {
    @ObservedObject var app: LCAppModel
    @EnvironmentObject private var sharedModel: SharedModel
    
    @State private var showingSecurityAlert = false
    @State private var passcodeInput = ""
    
    var body: some View {
        Form {
            // MARK: - UI / UX (Features 1-20)
            Section("UI / UX") {
                Toggle("List View", isOn: $app.uiFeatureSet.viewModeList)
                Toggle("Grid View", isOn: $app.uiFeatureSet.viewModeGrid)
                Toggle("Compact Spacing", isOn: $app.uiFeatureSet.compactSpacing)
                Toggle("Show App Badges", isOn: $app.uiFeatureSet.showAppBadges)
                Toggle("Show Launch Counts", isOn: $app.uiFeatureSet.showLaunchCounts)
                Toggle("Show App Size", isOn: $app.uiFeatureSet.showAppSize)
                Toggle("Show App Version", isOn: $app.uiFeatureSet.showAppVersion)
                Toggle("Show Bundle ID", isOn: $app.uiFeatureSet.showBundleId)
                Toggle("Show Developer Name", isOn: $app.uiFeatureSet.showDeveloperName)
                Toggle("Show App Icon on Home", isOn: $app.uiFeatureSet.showAppIconOnHome)
                Toggle("Hide System Apps", isOn: $app.uiFeatureSet.hideSystemApps)
                Toggle("Hide Container Apps", isOn: $app.uiFeatureSet.hideContainerApps)
                Toggle("Sort by Name", isOn: $app.uiFeatureSet.sortByName)
                Toggle("Sort by Date", isOn: $app.uiFeatureSet.sortByDate)
                Toggle("Sort by Size", isOn: $app.uiFeatureSet.sortBySize)
                Toggle("Sort by Launch Count", isOn: $app.uiFeatureSet.sortByLaunchCount)
                Toggle("Dark Mode", isOn: $app.uiFeatureSet.darkMode)
                Toggle("Light Mode", isOn: $app.uiFeatureSet.lightMode)
                Toggle("System Theme", isOn: $app.uiFeatureSet.systemTheme)
            }
            
            // MARK: - Security / Passcode (Features 21-40)
            Section("Security / Passcode") {
                Toggle("Require Passcode", isOn: $app.uiFeatureSet.requirePasscode)
                Toggle("Require Biometric", isOn: $app.uiFeatureSet.requireBiometric)
                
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
                Toggle("Network Access", isOn: $app.uiFeatureSet.networkAccessAllowed)
                Toggle("Location Access", isOn: $app.uiFeatureSet.locationAccessAllowed)
                Toggle("Camera Access", isOn: $app.uiFeatureSet.cameraAccessAllowed)
                Toggle("Microphone Access", isOn: $app.uiFeatureSet.microphoneAccessAllowed)
                Toggle("Contacts Access", isOn: $app.uiFeatureSet.contactsAccessAllowed)
                Toggle("Data Encryption", isOn: $app.uiFeatureSet.dataEncryptionEnabled)
                Toggle("Skip Code Signing", isOn: $app.uiFeatureSet.dontSign)
                Toggle("Jailbreak Detection Bypass", isOn: $app.uiFeatureSet.jailbreakDetectionBypass)
                Toggle("Anti-Tamper", isOn: $app.uiFeatureSet.antiTamperEnabled)
                Toggle("Secure Enclave", isOn: $app.uiFeatureSet.secureEnclaveEnabled)
                Toggle("Keychain Protection", isOn: $app.uiFeatureSet.keychainProtectionEnabled)
                Toggle("Sandbox Enforcement", isOn: $app.uiFeatureSet.sandboxEnforcement)
                Toggle("Entitlement Check", isOn: $app.uiFeatureSet.entitlementCheck)
                Toggle("Code Signature Validation", isOn: $app.uiFeatureSet.codeSignatureValidation)
                Toggle("Runtime Protection", isOn: $app.uiFeatureSet.runtimeProtection)
            }
            
            // MARK: - Performance (Features 41-60)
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
                Toggle("GPU Acceleration", isOn: $app.uiFeatureSet.gpuAcceleration)
                Toggle("Metal Enabled", isOn: $app.uiFeatureSet.metalEnabled)
                Toggle("Thread Priority Boost", isOn: $app.uiFeatureSet.threadPriorityBoost)
                Toggle("I/O Priority High", isOn: $app.uiFeatureSet.ioPriorityHigh)
                Toggle("Prewarm App", isOn: $app.uiFeatureSet.prewarmApp)
                Toggle("Cache Warmup", isOn: $app.uiFeatureSet.cacheWarmup)
                Toggle("Lazy Loading", isOn: $app.uiFeatureSet.lazyLoading)
                Toggle("Background Termination", isOn: $app.uiFeatureSet.backgroundTermination)
                Toggle("Memory Compression", isOn: $app.uiFeatureSet.memoryCompression)
                Toggle("ZRAM Enabled", isOn: $app.uiFeatureSet.zramEnabled)
                Toggle("Swap Disabled", isOn: $app.uiFeatureSet.swapDisabled)
                Toggle("CPU Affinity", isOn: $app.uiFeatureSet.cpuAffinity)
                Toggle("GPU Affinity", isOn: $app.uiFeatureSet.gpuAffinity)
                Toggle("Thermal Throttling Bypass", isOn: $app.uiFeatureSet.thermalThrottlingBypass)
            }
            
            // MARK: - Integration (Features 61-80)
            Section("Integration") {
                Toggle("Siri Shortcut", isOn: $app.uiFeatureSet.siriShortcutEnabled)
                Toggle("Widget Support", isOn: $app.uiFeatureSet.widgetEnabled)
                Toggle("Share Extension Target", isOn: $app.uiFeatureSet.shareExtensionTarget)
                Toggle("URL Scheme Handler", isOn: $app.uiFeatureSet.urlSchemeHandler)
                Toggle("Shortcuts App Integration", isOn: $app.uiFeatureSet.shortcutsAppIntegration)
                Toggle("Handoff", isOn: $app.uiFeatureSet.handoffEnabled)
                Toggle("Universal Links", isOn: $app.uiFeatureSet.universalLinksEnabled)
                Toggle("Universal Clipboard", isOn: $app.uiFeatureSet.universalClipboard)
                Toggle("AirDrop Receiver", isOn: $app.uiFeatureSet.airDropReceiver)
                Toggle("AirDrop Sender", isOn: $app.uiFeatureSet.airDropSender)
                Toggle("Continuity Camera", isOn: $app.uiFeatureSet.continuityCamera)
                Toggle("Sidecar", isOn: $app.uiFeatureSet.sidecarEnabled)
                Toggle("Apple Watch Integration", isOn: $app.uiFeatureSet.appleWatchIntegration)
                Toggle("CarPlay", isOn: $app.uiFeatureSet.carPlayEnabled)
                Toggle("HomeKit Integration", isOn: $app.uiFeatureSet.homeKitIntegration)
                Toggle("HealthKit Integration", isOn: $app.uiFeatureSet.healthKitIntegration)
                Toggle("CloudKit Sync", isOn: $app.uiFeatureSet.cloudKitSync)
                Toggle("App Group Sync", isOn: $app.uiFeatureSet.appGroupSync)
                Toggle("Keychain Sync", isOn: $app.uiFeatureSet.keychainSync)
                Toggle("iCloud Sync", isOn: $app.uiFeatureSet.iCloudSync)
            }
            
            // MARK: - Developer / Debug (Features 81-100)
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
                Toggle("Verbose Logging", isOn: $app.uiFeatureSet.verboseLogging)
                Toggle("Network Inspector", isOn: $app.uiFeatureSet.networkInspector)
                Toggle("HTTP Interceptor", isOn: $app.uiFeatureSet.httpInterceptor)
                Toggle("SSL Pinning Bypass", isOn: $app.uiFeatureSet.sslPinningBypass)
                Toggle("Certificate Trust Bypass", isOn: $app.uiFeatureSet.certificateTrustBypass)
                Toggle("Method Swizzling", isOn: $app.uiFeatureSet.methodSwizzling)
                Toggle("Class Dump", isOn: $app.uiFeatureSet.classDump)
                Toggle("Selector Tracing", isOn: $app.uiFeatureSet.selectorTracing)
                Toggle("Message Tracing", isOn: $app.uiFeatureSet.messageTracing)
                Toggle("Object Graph Inspector", isOn: $app.uiFeatureSet.objectGraphInspector)
            }
            
            // MARK: - Media & Input (Features 101-120)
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
                Toggle("Audio Route Override", isOn: $app.uiFeatureSet.audioRouteOverride)
                Toggle("Microphone Mute", isOn: $app.uiFeatureSet.microphoneMute)
                Toggle("Camera Mute", isOn: $app.uiFeatureSet.cameraMute)
                Toggle("Speaker Force On", isOn: $app.uiFeatureSet.speakerForceOn)
                Toggle("Headphone Detection Bypass", isOn: $app.uiFeatureSet.headphoneDetectionBypass)
                Toggle("Bluetooth Audio Priority", isOn: $app.uiFeatureSet.bluetoothAudioPriority)
                Toggle("Spatial Audio", isOn: $app.uiFeatureSet.spatialAudioEnabled)
                Toggle("Dolby Atmos", isOn: $app.uiFeatureSet.dolbyAtmosEnabled)
                Toggle("Equalizer", isOn: $app.uiFeatureSet.equalizerEnabled)
                Toggle("Bass Boost", isOn: $app.uiFeatureSet.bassBoost)
                Toggle("Surround Sound", isOn: $app.uiFeatureSet.surroundSound)
                Toggle("Noise Cancellation", isOn: $app.uiFeatureSet.noiseCancellation)
                Toggle("Transparency Mode", isOn: $app.uiFeatureSet.transparencyMode)
                Toggle("Input Gain Boost", isOn: $app.uiFeatureSet.inputGainBoost)
                Toggle("Output Volume Boost", isOn: $app.uiFeatureSet.outputVolumeBoost)
            }
            
            // MARK: - Privacy & Network (Features 121-140)
            Section("Privacy & Network") {
                Toggle("Location Spoofing", isOn: $app.uiFeatureSet.locationSpoofingEnabled)
                Toggle("VPN Enabled", isOn: $app.uiFeatureSet.vpnEnabled)
                Toggle("Analytics Blocking", isOn: $app.uiFeatureSet.analyticsBlockingEnabled)
                Toggle("Block In-App Purchases", isOn: $app.uiFeatureSet.inAppPurchaseBlocked)
                Toggle("Network Proxy", isOn: $app.uiFeatureSet.proxyEnabled)
                Toggle("DNS over HTTPS", isOn: $app.uiFeatureSet.dnsOverHttps)
                Toggle("DNS over TLS", isOn: $app.uiFeatureSet.dnsOverTls)
                Toggle("Custom DNS Server", isOn: $app.uiFeatureSet.customDnsServer)
                Toggle("Ad Block at Network Level", isOn: $app.uiFeatureSet.adBlockAtNetworkLevel)
                Toggle("Tracker Blocking", isOn: $app.uiFeatureSet.trackerBlocking)
                Toggle("Fingerprint Blocking", isOn: $app.uiFeatureSet.fingerprintBlocking)
                Toggle("Cookie Blocking", isOn: $app.uiFeatureSet.cookieBlocking)
                Toggle("Referrer Blocking", isOn: $app.uiFeatureSet.referrerBlocking)
                Toggle("User Agent Spoofing", isOn: $app.uiFeatureSet.userAgentSpoofing)
                Toggle("Language Spoofing", isOn: $app.uiFeatureSet.languageSpoofing)
                Toggle("Timezone Spoofing", isOn: $app.uiFeatureSet.timezoneSpoofing)
                Toggle("Locale Spoofing", isOn: $app.uiFeatureSet.localeSpoofing)
                Toggle("Carrier Spoofing", isOn: $app.uiFeatureSet.carrierSpoofing)
                Toggle("MCC/MNC Spoofing", isOn: $app.uiFeatureSet.mccMncSpoofing)
            }
            
            // MARK: - Lifecycle & Cloning (Features 141-160)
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
                Toggle("Background App Refresh", isOn: $app.uiFeatureSet.backgroundAppRefreshEnabled)
                Toggle("Always Allow Location", isOn: $app.uiFeatureSet.locationAlwaysAllowEnabled)
                Toggle("Notification Permission", isOn: $app.uiFeatureSet.notificationPermissionEnabled)
                Toggle("Background Location", isOn: $app.uiFeatureSet.backgroundLocationEnabled)
                Toggle("Background Audio", isOn: $app.uiFeatureSet.backgroundAudioEnabled)
                Toggle("Background Fetch", isOn: $app.uiFeatureSet.backgroundFetchEnabled)
                Toggle("Background Processing", isOn: $app.uiFeatureSet.backgroundProcessingEnabled)
                Toggle("Remote Notifications", isOn: $app.uiFeatureSet.remoteNotificationsEnabled)
                Toggle("VoIP", isOn: $app.uiFeatureSet.voipEnabled)
                Toggle("NFC Background", isOn: $app.uiFeatureSet.nfcBackgroundEnabled)
                Toggle("Bluetooth Background", isOn: $app.uiFeatureSet.bluetoothBackgroundEnabled)
                Toggle("Accessory Background", isOn: $app.uiFeatureSet.accessoryBackgroundEnabled)
                Toggle("Auto Restart on Crash", isOn: $app.uiFeatureSet.autoRestartOnCrash)
            }
            
            // MARK: - App Clips & Store (Features 161-180)
            Section("App Clips & Store") {
                Toggle("Auto-Create App Clips", isOn: $app.uiFeatureSet.appClipsAutoCreateEnabled)
                Toggle("Disable Analytics", isOn: $app.uiFeatureSet.analyticsDisableEnabled)
                Toggle("In-App Purchase Spoofing", isOn: $app.uiFeatureSet.inAppPurchaseSpoofing)
                Toggle("Receipt Validation Bypass", isOn: $app.uiFeatureSet.receiptValidationBypass)
                Toggle("StoreKit Sandbox", isOn: $app.uiFeatureSet.storeKitSandbox)
                Toggle("Subscription Bypass", isOn: $app.uiFeatureSet.subscriptionBypass)
                Toggle("Trial Reset", isOn: $app.uiFeatureSet.trialReset)
                Toggle("App Store Region Spoofing", isOn: $app.uiFeatureSet.appStoreRegionSpoofing)
                Toggle("TestFlight Integration", isOn: $app.uiFeatureSet.testFlightIntegration)
                Toggle("Enterprise Distribution", isOn: $app.uiFeatureSet.enterpriseDistribution)
                Toggle("Ad Hoc Distribution", isOn: $app.uiFeatureSet.adhocDistribution)
                Toggle("SideStore Integration", isOn: $app.uiFeatureSet.sideStoreIntegration)
                Toggle("AltStore Integration", isOn: $app.uiFeatureSet.altStoreIntegration)
                Toggle("Sideloading Enabled", isOn: $app.uiFeatureSet.sideloadingEnabled)
                Toggle("Auto Update", isOn: $app.uiFeatureSet.autoUpdateEnabled)
                
                HStack {
                    Text("Update Check Interval (h)")
                    Spacer()
                    TextField("24", text: Binding(
                        get: { "\(app.uiFeatureSet.updateCheckInterval)" },
                        set: { app.uiFeatureSet.updateCheckInterval = Int($0) ?? 24 }
                    ))
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.trailing)
                }
                Toggle("Delta Updates", isOn: $app.uiFeatureSet.deltaUpdates)
                Toggle("App Thinning", isOn: $app.uiFeatureSet.appThinning)
                Toggle("On-Demand Resources", isOn: $app.uiFeatureSet.onDemandResources)
            }
            
            // MARK: - Siri & Data (Features 181-200)
            Section("Siri & Data") {
                Toggle("Siri & Search Integration", isOn: $app.uiFeatureSet.siriSearchIntegrationEnabled)
                Toggle("Low Data Mode", isOn: $app.uiFeatureSet.lowDataModeEnabled)
                Toggle("Energy Saver Mode", isOn: $app.uiFeatureSet.energySaverModeEnabled)
                Toggle("File Access Control", isOn: $app.uiFeatureSet.fileAccessControlEnabled)
                Toggle("Per-App Mic Control", isOn: $app.uiFeatureSet.microphoneAccessPerAppEnabled)
                Toggle("Contacts Read-Only", isOn: $app.uiFeatureSet.contactsReadOnly)
                Toggle("Calendar Read-Only", isOn: $app.uiFeatureSet.calendarReadOnly)
                Toggle("Photos Read-Only", isOn: $app.uiFeatureSet.photosReadOnly)
                Toggle("Health Data Read-Only", isOn: $app.uiFeatureSet.healthDataReadOnly)
                Toggle("Location Read-Only", isOn: $app.uiFeatureSet.locationReadOnly)
                Toggle("Camera Read-Only", isOn: $app.uiFeatureSet.cameraReadOnly)
                Toggle("Microphone Read-Only", isOn: $app.uiFeatureSet.microphoneReadOnly)
                Toggle("Speech Recognition Opt-Out", isOn: $app.uiFeatureSet.speechRecognitionOptOut)
                Toggle("Dictation Opt-Out", isOn: $app.uiFeatureSet.dictationOptOut)
                Toggle("Typing Data Opt-Out", isOn: $app.uiFeatureSet.typingDataOptOut)
                Toggle("Crash Report Opt-Out", isOn: $app.uiFeatureSet.crashReportOptOut)
                Toggle("Diagnostic Opt-Out", isOn: $app.uiFeatureSet.diagnosticOptOut)
                Toggle("Personalized Ads Opt-Out", isOn: $app.uiFeatureSet.personalizedAdsOptOut)
                Toggle("Data Broker Opt-Out", isOn: $app.uiFeatureSet.dataBrokerOptOut)
                Toggle("Third-Party Sharing Blocked", isOn: $app.uiFeatureSet.thirdPartySharingBlocked)
            }
            
            // MARK: - System & Sync (Features 201-220)
            Section("System & Sync") {
                Toggle("Screen Time Limits", isOn: $app.uiFeatureSet.screenTimeLimitsEnabled)
                Toggle("ATS Bypass", isOn: $app.uiFeatureSet.atsBypassEnabled)
                Toggle("Clear App Cache on Exit", isOn: $app.uiFeatureSet.clearAppCacheOnExit)
                Toggle("Clear Cookies on Exit", isOn: $app.uiFeatureSet.clearCookiesOnExit)
                Toggle("Clear Local Storage on Exit", isOn: $app.uiFeatureSet.clearLocalStorageOnExit)
                Toggle("Clear IndexedDB on Exit", isOn: $app.uiFeatureSet.clearIndexedDBOnExit)
                Toggle("Clear WebSQL on Exit", isOn: $app.uiFeatureSet.clearWebSQLOnExit)
                Toggle("Clear Cache on Launch", isOn: $app.uiFeatureSet.clearCacheOnLaunch)
                Toggle("Disable Auto Updates", isOn: $app.uiFeatureSet.disableAutoUpdates)
                Toggle("Disable Background Refresh", isOn: $app.uiFeatureSet.disableBackgroundRefresh)
                Toggle("Disable Location Services", isOn: $app.uiFeatureSet.disableLocationServices)
                Toggle("Disable Motion Sensors", isOn: $app.uiFeatureSet.disableMotionSensors)
                Toggle("Disable Orientation Sensors", isOn: $app.uiFeatureSet.disableOrientationSensors)
                Toggle("Disable Proximity Sensor", isOn: $app.uiFeatureSet.disableProximitySensor)
                Toggle("Disable Ambient Light Sensor", isOn: $app.uiFeatureSet.disableAmbientLightSensor)
                Toggle("Disable Barometer", isOn: $app.uiFeatureSet.disableBarometer)
                Toggle("Disable Gyroscope", isOn: $app.uiFeatureSet.disableGyroscope)
                Toggle("Disable Accelerometer", isOn: $app.uiFeatureSet.disableAccelerometer)
                Toggle("Disable Magnetometer", isOn: $app.uiFeatureSet.disableMagnetometer)
                Toggle("Disable Face ID", isOn: $app.uiFeatureSet.disableFaceID)
                Toggle("Disable Touch ID", isOn: $app.uiFeatureSet.disableTouchID)
            }
            
            // MARK: - JIT & Signing (Features 221-240)
            Section("JIT & Signing") {
                Toggle("JIT Enabled", isOn: $app.uiFeatureSet.jitEnabled)
                Toggle("JIT Wait for VPN", isOn: $app.uiFeatureSet.jitWaitForVpn)
                Toggle("JIT Pairing File", isOn: $app.uiFeatureSet.jitPairingFileEnabled)
                Toggle("JIT Custom Script", isOn: $app.uiFeatureSet.jitCustomScriptEnabled)
                HStack {
                    Text("JIT Script JS")
                    Spacer()
                    TextField("", text: Binding(
                        get: { app.uiFeatureSet.jitLaunchScriptJs },
                        set: { app.uiFeatureSet.jitLaunchScriptJs = $0 }
                    ))
                }
                Toggle("Classic Mode", isOn: $app.uiFeatureSet.classicMode)
                Toggle("32-bit Mode", isOn: $app.uiFeatureSet.is32bit)
                Toggle("32-bit Emulator", isOn: $app.uiFeatureSet.is32bitEmulator)
                HStack {
                    Text("32-bit Emulator")
                    Spacer()
                    TextField("", text: Binding(
                        get: { app.uiFeatureSet.selected32bitEmulator },
                        set: { app.uiFeatureSet.selected32bitEmulator = $0 }
                    ))
                }
                Toggle("Spoof SDK Version", isOn: $app.uiFeatureSet.spoofSDKVersion)
                Toggle("Force Resign on Launch", isOn: $app.uiFeatureSet.forceResignOnLaunch)
                Toggle("Skip Code Signing", isOn: $app.uiFeatureSet.skipCodeSigning)
                Toggle("Ad Hoc Signing", isOn: $app.uiFeatureSet.adHocSigning)
                Toggle("Enterprise Signing", isOn: $app.uiFeatureSet.enterpriseSigning)
                Toggle("Developer Signing", isOn: $app.uiFeatureSet.developerSigning)
                Toggle("Auto Signing", isOn: $app.uiFeatureSet.autoSigning)
                Toggle("Resign on Launch", isOn: $app.uiFeatureSet.resignOnLaunch)
                Toggle("Verify Signature", isOn: $app.uiFeatureSet.verifySignature)
                Toggle("Skip Verification", isOn: $app.uiFeatureSet.skipVerification)
                Toggle("Temporary Signing", isOn: $app.uiFeatureSet.temporarySigning)
            }
            
            // MARK: - Multitasking (Features 241-260)
            Section("Multitasking") {
                Toggle("Multitask Mode", isOn: $app.uiFeatureSet.multitaskMode)
                Toggle("Multitask Guest App", isOn: $app.uiFeatureSet.multitaskGuestApp)
                Toggle("Split View", isOn: $app.uiFeatureSet.splitViewEnabled)
                Toggle("Slide Over", isOn: $app.uiFeatureSet.slideOverEnabled)
                Toggle("Picture in Picture", isOn: $app.uiFeatureSet.pictureInPicture)
                Toggle("Stage Manager", isOn: $app.uiFeatureSet.stageManagerEnabled)
                Toggle("External Display", isOn: $app.uiFeatureSet.externalDisplaySupport)
                Toggle("Keyboard Support", isOn: $app.uiFeatureSet.keyboardSupport)
                Toggle("Mouse Support", isOn: $app.uiFeatureSet.mouseSupport)
                Toggle("Trackpad Support", isOn: $app.uiFeatureSet.trackpadSupport)
                Toggle("Game Controller", isOn: $app.uiFeatureSet.gameControllerSupport)
                Toggle("Touch Bar", isOn: $app.uiFeatureSet.touchBarSupport)
                Toggle("Force Touch", isOn: $app.uiFeatureSet.forceTouchSupport)
                Toggle("Hover Effect", isOn: $app.uiFeatureSet.hoverEffectSupport)
                Toggle("Window Resizing", isOn: $app.uiFeatureSet.windowResizing)
                Toggle("Window Snapping", isOn: $app.uiFeatureSet.windowSnapping)
                Toggle("Window Tiling", isOn: $app.uiFeatureSet.windowTiling)
                Toggle("Window Grouping", isOn: $app.uiFeatureSet.windowGrouping)
                Toggle("Window Tabbing", isOn: $app.uiFeatureSet.windowTabbing)
                Toggle("Window Stacking", isOn: $app.uiFeatureSet.windowStacking)
            }
            
            // MARK: - File System (Features 261-280)
            Section("File System") {
                Toggle("File Sharing", isOn: $app.uiFeatureSet.fileSharingEnabled)
                Toggle("Documents Access", isOn: $app.uiFeatureSet.documentsAccess)
                Toggle("TMP Access", isOn: $app.uiFeatureSet.tmpAccess)
                Toggle("Library Access", isOn: $app.uiFeatureSet.libraryAccess)
                Toggle("Caches Access", isOn: $app.uiFeatureSet.cachesAccess)
                Toggle("Preferences Access", isOn: $app.uiFeatureSet.preferencesAccess)
                Toggle("Keychain Access", isOn: $app.uiFeatureSet.keychainAccess)
                Toggle("Cookies Access", isOn: $app.uiFeatureSet.cookiesAccess)
                Toggle("Database Access", isOn: $app.uiFeatureSet.databaseAccess)
                Toggle("Realm Access", isOn: $app.uiFeatureSet.realmAccess)
                Toggle("Core Data Access", isOn: $app.uiFeatureSet.coreDataAccess)
                Toggle("SQLite Access", isOn: $app.uiFeatureSet.sqliteAccess)
                Toggle("File Provider Access", isOn: $app.uiFeatureSet.fileProviderAccess)
                Toggle("iCloud Drive Access", isOn: $app.uiFeatureSet.iCloudDriveAccess)
                Toggle("Dropbox Integration", isOn: $app.uiFeatureSet.dropboxIntegration)
                Toggle("Google Drive Integration", isOn: $app.uiFeatureSet.googleDriveIntegration)
                Toggle("OneDrive Integration", isOn: $app.uiFeatureSet.onedriveIntegration)
                Toggle("Box Integration", isOn: $app.uiFeatureSet.boxIntegration)
                Toggle("FTP Support", isOn: $app.uiFeatureSet.ftpSupport)
                Toggle("SMB Support", isOn: $app.uiFeatureSet.smbSupport)
                Toggle("WebDAV Support", isOn: $app.uiFeatureSet.webdavSupport)
            }
            
            // MARK: - Networking (Features 281-300)
            Section("Networking") {
                Toggle("HTTP/2", isOn: $app.uiFeatureSet.http2Enabled)
                Toggle("HTTP/3", isOn: $app.uiFeatureSet.http3Enabled)
                Toggle("WebSocket", isOn: $app.uiFeatureSet.websocketEnabled)
                Toggle("gRPC", isOn: $app.uiFeatureSet.grpcEnabled)
                Toggle("GraphQL", isOn: $app.uiFeatureSet.graphqlEnabled)
                Toggle("REST API", isOn: $app.uiFeatureSet.restApiEnabled)
                Toggle("SOAP", isOn: $app.uiFeatureSet.soapEnabled)
                Toggle("XML-RPC", isOn: $app.uiFeatureSet.xmlRpcEnabled)
                Toggle("JSON-RPC", isOn: $app.uiFeatureSet.jsonRpcEnabled)
                Toggle("WebSocket Client", isOn: $app.uiFeatureSet.websocketClient)
                Toggle("SSE Client", isOn: $app.uiFeatureSet.sseClient)
                Toggle("Long Polling", isOn: $app.uiFeatureSet.longPolling)
                Toggle("WebSocket Server", isOn: $app.uiFeatureSet.websocketServer)
                Toggle("HTTP Server", isOn: $app.uiFeatureSet.httpServer)
                Toggle("HTTPS Server", isOn: $app.uiFeatureSet.httpsServer)
                Toggle("Proxy Auto Config", isOn: $app.uiFeatureSet.proxyAutoConfig)
                HStack {
                    Text("Proxy PAC URL")
                    Spacer()
                    TextField("", text: Binding(
                        get: { app.uiFeatureSet.proxyPacUrl },
                        set: { app.uiFeatureSet.proxyPacUrl = $0 }
                    ))
                }
                Toggle("Proxy Direct", isOn: $app.uiFeatureSet.proxyDirect)
                Toggle("Proxy Auto", isOn: $app.uiFeatureSet.proxyAuto)
                Toggle("Proxy Manual", isOn: $app.uiFeatureSet.proxyManual)
                Toggle("SOCKS Proxy", isOn: $app.uiFeatureSet.socksProxy)
                Toggle("HTTP Proxy", isOn: $app.uiFeatureSet.httpProxy)
                Toggle("HTTPS Proxy", isOn: $app.uiFeatureSet.httpsProxy)
                HStack {
                    Text("No Proxy Domains")
                    Spacer()
                    TextField("", text: Binding(
                        get: { app.uiFeatureSet.noProxyDomains },
                        set: { app.uiFeatureSet.noProxyDomains = $0 }
                    ))
                }
            }
            
            // MARK: - Localization (Features 301-320)
            Section("Localization") {
                Toggle("English", isOn: $app.uiFeatureSet.enLocale)
                Toggle("French", isOn: $app.uiFeatureSet.frLocale)
                Toggle("German", isOn: $app.uiFeatureSet.deLocale)
                Toggle("Spanish", isOn: $app.uiFeatureSet.esLocale)
                Toggle("Italian", isOn: $app.uiFeatureSet.itLocale)
                Toggle("Japanese", isOn: $app.uiFeatureSet.jaLocale)
                Toggle("Korean", isOn: $app.uiFeatureSet.koLocale)
                Toggle("Chinese", isOn: $app.uiFeatureSet.zhLocale)
                Toggle("Russian", isOn: $app.uiFeatureSet.ruLocale)
                Toggle("Portuguese", isOn: $app.uiFeatureSet.ptLocale)
                Toggle("Dutch", isOn: $app.uiFeatureSet.nlLocale)
                Toggle("Polish", isOn: $app.uiFeatureSet.plLocale)
                Toggle("Turkish", isOn: $app.uiFeatureSet.trLocale)
                Toggle("Arabic", isOn: $app.uiFeatureSet.arLocale)
                Toggle("Hindi", isOn: $app.uiFeatureSet.hiLocale)
                Toggle("Thai", isOn: $app.uiFeatureSet.thLocale)
                Toggle("Vietnamese", isOn: $app.uiFeatureSet.viLocale)
                Toggle("Indonesian", isOn: $app.uiFeatureSet.idLocale)
                Toggle("Malay", isOn: $app.uiFeatureSet.msLocale)
                Toggle("Tagalog", isOn: $app.uiFeatureSet.tlLocale)
            }
            
            // MARK: - Accessibility (Features 321-340)
            Section("Accessibility") {
                Toggle("VoiceOver", isOn: $app.uiFeatureSet.voiceOverEnabled)
                Toggle("Switch Control", isOn: $app.uiFeatureSet.switchControlEnabled)
                Toggle("Assistive Touch", isOn: $app.uiFeatureSet.assistiveTouch)
                Toggle("Voice Control", isOn: $app.uiFeatureSet.voiceControl)
                Toggle("Dictation", isOn: $app.uiFeatureSet.dictationEnabled)
                Toggle("Speak Selection", isOn: $app.uiFeatureSet.speakSelection)
                Toggle("Speak Screen", isOn: $app.uiFeatureSet.speakScreen)
                Toggle("Reduce Motion", isOn: $app.uiFeatureSet.reduceMotion)
                Toggle("Reduce Transparency", isOn: $app.uiFeatureSet.reduceTransparency)
                Toggle("Increase Contrast", isOn: $app.uiFeatureSet.increaseContrast)
                Toggle("Bold Text", isOn: $app.uiFeatureSet.boldText)
                Toggle("Larger Text", isOn: $app.uiFeatureSet.largerText)
                Toggle("Button Shapes", isOn: $app.uiFeatureSet.buttonShapes)
                Toggle("Labels On", isOn: $app.uiFeatureSet.labelsOn)
                Toggle("Darken Colors", isOn: $app.uiFeatureSet.darkenColors)
                Toggle("Reduce White Point", isOn: $app.uiFeatureSet.reduceWhitePoint)
                Toggle("Invert Colors", isOn: $app.uiFeatureSet.invertColors)
                Toggle("Grayscale", isOn: $app.uiFeatureSet.grayscale)
                Toggle("Color Filters", isOn: $app.uiFeatureSet.colorFilters)
                Toggle("Smart Invert", isOn: $app.uiFeatureSet.smartInvert)
                Toggle("Classic Invert", isOn: $app.uiFeatureSet.classicInvert)
                Toggle("Zoom", isOn: $app.uiFeatureSet.zoomEnabled)
            }
            
            // MARK: - Media Playback (Features 341-360)
            Section("Media Playback") {
                Toggle("Background Audio Playback", isOn: $app.uiFeatureSet.backgroundAudioPlayback)
                Toggle("Picture in Picture Video", isOn: $app.uiFeatureSet.pictureInPictureVideo)
                Toggle("AirPlay Receiver", isOn: $app.uiFeatureSet.airPlayReceiver)
                Toggle("AirPlay Sender", isOn: $app.uiFeatureSet.airPlaySender)
                Toggle("Chromecast Support", isOn: $app.uiFeatureSet.chromecastSupport)
                Toggle("DLNA Support", isOn: $app.uiFeatureSet.dlnaSupport)
                Toggle("Miracast Support", isOn: $app.uiFeatureSet.miracastSupport)
                Toggle("HDMI Output", isOn: $app.uiFeatureSet.hdmiOutput)
                Toggle("VGA Output", isOn: $app.uiFeatureSet.vgaOutput)
                Toggle("DisplayPort Output", isOn: $app.uiFeatureSet.displayPortOutput)
                Toggle("Thunderbolt Output", isOn: $app.uiFeatureSet.thunderboltOutput)
                Toggle("USB Audio", isOn: $app.uiFeatureSet.usbAudio)
                Toggle("Bluetooth Audio", isOn: $app.uiFeatureSet.bluetoothAudio)
                Toggle("Wired Headset", isOn: $app.uiFeatureSet.wiredHeadset)
                Toggle("Wireless Headset", isOn: $app.uiFeatureSet.wirelessHeadset)
                Toggle("Built-In Speakers", isOn: $app.uiFeatureSet.builtInSpeakers)
                Toggle("Microphone Input", isOn: $app.uiFeatureSet.microphoneInput)
                Toggle("Line In Input", isOn: $app.uiFeatureSet.lineInInput)
                Toggle("Digital Audio Out", isOn: $app.uiFeatureSet.digitalAudioOut)
                Toggle("Analog Audio Out", isOn: $app.uiFeatureSet.analogAudioOut)
                Toggle("MIDI Support", isOn: $app.uiFeatureSet.midiSupport)
            }
            
            // MARK: - Sensors (Features 361-380)
            Section("Sensors") {
                Toggle("Accelerometer", isOn: $app.uiFeatureSet.accelerometerAccess)
                Toggle("Gyroscope", isOn: $app.uiFeatureSet.gyroscopeAccess)
                Toggle("Magnetometer", isOn: $app.uiFeatureSet.magnetometerAccess)
                Toggle("Barometer", isOn: $app.uiFeatureSet.barometerAccess)
                Toggle("Proximity", isOn: $app.uiFeatureSet.proximityAccess)
                Toggle("Ambient Light", isOn: $app.uiFeatureSet.ambientLightAccess)
                Toggle("Hall Effect", isOn: $app.uiFeatureSet.hallEffectAccess)
                Toggle("Temperature", isOn: $app.uiFeatureSet.temperatureAccess)
                Toggle("Humidity", isOn: $app.uiFeatureSet.humidityAccess)
                Toggle("Pressure", isOn: $app.uiFeatureSet.pressureAccess)
                Toggle("UV", isOn: $app.uiFeatureSet.uvAccess)
                Toggle("Heart Rate", isOn: $app.uiFeatureSet.heartRateAccess)
                Toggle("Blood Oxygen", isOn: $app.uiFeatureSet.bloodOxygenAccess)
                Toggle("ECG", isOn: $app.uiFeatureSet.ecgAccess)
                Toggle("Blood Pressure", isOn: $app.uiFeatureSet.bloodPressureAccess)
                Toggle("Glucose", isOn: $app.uiFeatureSet.glucoseAccess)
                Toggle("Sleep Tracking", isOn: $app.uiFeatureSet.sleepTracking)
                Toggle("Step Tracking", isOn: $app.uiFeatureSet.stepTracking)
                Toggle("Distance Tracking", isOn: $app.uiFeatureSet.distanceTracking)
                Toggle("Calorie Tracking", isOn: $app.uiFeatureSet.calorieTracking)
                Toggle("Floor Tracking", isOn: $app.uiFeatureSet.floorTracking)
            }
            
            // MARK: - Location (Features 381-400)
            Section("Location") {
                Toggle("GPS Access", isOn: $app.uiFeatureSet.gpsAccess)
                Toggle("GLONASS Access", isOn: $app.uiFeatureSet.glonassAccess)
                Toggle("Galileo Access", isOn: $app.uiFeatureSet.galileoAccess)
                Toggle("BeiDou Access", isOn: $app.uiFeatureSet.beidouAccess)
                Toggle("QZSS Access", isOn: $app.uiFeatureSet.qzssAccess)
                Toggle("Cell Tower Location", isOn: $app.uiFeatureSet.cellTowerLocation)
                Toggle("WiFi Location", isOn: $app.uiFeatureSet.wifiLocation)
                Toggle("Bluetooth Location", isOn: $app.uiFeatureSet.bluetoothLocation)
                Toggle("IP Geolocation", isOn: $app.uiFeatureSet.ipGeolocation)
                Toggle("Compass Access", isOn: $app.uiFeatureSet.compassAccess)
                Toggle("Heading Access", isOn: $app.uiFeatureSet.headingAccess)
                Toggle("Altitude Access", isOn: $app.uiFeatureSet.altitudeAccess)
                Toggle("Speed Access", isOn: $app.uiFeatureSet.speedAccess)
                Toggle("Course Access", isOn: $app.uiFeatureSet.courseAccess)
                Toggle("Floor Access", isOn: $app.uiFeatureSet.floorAccess)
                Toggle("Region Monitoring", isOn: $app.uiFeatureSet.regionMonitoring)
                Toggle("Beacon Monitoring", isOn: $app.uiFeatureSet.beaconMonitoring)
                Toggle("Geofencing", isOn: $app.uiFeatureSet.geofencing)
                Toggle("Visit Monitoring", isOn: $app.uiFeatureSet.visitMonitoring)
                Toggle("Significant Location Change", isOn: $app.uiFeatureSet.significantLocationChange)
            }
            
            // MARK: - Camera & Photos (Features 401-420)
            Section("Camera & Photos") {
                Toggle("Camera Access", isOn: $app.uiFeatureSet.cameraAccess)
                Toggle("Camera Flash", isOn: $app.uiFeatureSet.cameraFlash)
                Toggle("Camera HDR", isOn: $app.uiFeatureSet.cameraHdr)
                Toggle("Camera Night Mode", isOn: $app.uiFeatureSet.cameraNightMode)
                Toggle("Camera Portrait Mode", isOn: $app.uiFeatureSet.cameraPortraitMode)
                Toggle("Camera Panorama", isOn: $app.uiFeatureSet.cameraPanorama)
                Toggle("Camera Slo-Mo", isOn: $app.uiFeatureSet.cameraSloMo)
                Toggle("Camera Time Lapse", isOn: $app.uiFeatureSet.cameraTimeLapse)
                Toggle("Camera Video 4K", isOn: $app.uiFeatureSet.cameraVideo4K)
                Toggle("Camera Video 1080p", isOn: $app.uiFeatureSet.cameraVideo1080p)
                Toggle("Camera Video 720p", isOn: $app.uiFeatureSet.cameraVideo720p)
                Toggle("Camera Front/Rear Switch", isOn: $app.uiFeatureSet.cameraFrontRearSwitch)
                Toggle("Camera Zoom", isOn: $app.uiFeatureSet.cameraZoom)
                Toggle("Camera Focus Lock", isOn: $app.uiFeatureSet.cameraFocusLock)
                Toggle("Camera Exposure Lock", isOn: $app.uiFeatureSet.cameraExposureLock)
                Toggle("Camera White Balance Lock", isOn: $app.uiFeatureSet.cameraWhiteBalanceLock)
                Toggle("Photo Library Access", isOn: $app.uiFeatureSet.photoLibraryAccess)
                Toggle("Photo Library Write", isOn: $app.uiFeatureSet.photoLibraryWrite)
                Toggle("Photo Library Read-Only", isOn: $app.uiFeatureSet.photoLibraryReadOnly)
                Toggle("iCloud Photos", isOn: $app.uiFeatureSet.iCloudPhotos)
                Toggle("Shared Albums", isOn: $app.uiFeatureSet.sharedAlbums)
            }
            
            // MARK: - Audio (Features 421-440)
            Section("Audio") {
                Toggle("Microphone Access", isOn: $app.uiFeatureSet.microphoneAccess)
                Toggle("Microphone Noise Reduction", isOn: $app.uiFeatureSet.microphoneNoiseReduction)
                Toggle("Microphone Echo Cancellation", isOn: $app.uiFeatureSet.microphoneEchoCancellation)
                Toggle("Microphone Auto Gain", isOn: $app.uiFeatureSet.microphoneAutoGain)
                Toggle("Microphone Stereo", isOn: $app.uiFeatureSet.microphoneStereo)
                Toggle("Microphone Surround", isOn: $app.uiFeatureSet.microphoneSurround)
                Toggle("Speaker Output", isOn: $app.uiFeatureSet.speakerOutput)
                Toggle("Speaker Stereo", isOn: $app.uiFeatureSet.speakerStereo)
                Toggle("Speaker Surround", isOn: $app.uiFeatureSet.speakerSurround)
                Toggle("Headphone Output", isOn: $app.uiFeatureSet.headphoneOutput)
                Toggle("Line Out Output", isOn: $app.uiFeatureSet.lineOutOutput)
                Toggle("Optical Out", isOn: $app.uiFeatureSet.opticalOut)
                Toggle("HDMI Audio Out", isOn: $app.uiFeatureSet.hdmiAudioOut)
                Toggle("Bluetooth HFP", isOn: $app.uiFeatureSet.bluetoothHfp)
                Toggle("Bluetooth A2DP", isOn: $app.uiFeatureSet.bluetoothA2dp)
                Toggle("Bluetooth LE Audio", isOn: $app.uiFeatureSet.bluetoothLeAudio)
                Toggle("AirPods Spatial", isOn: $app.uiFeatureSet.airPodsSpatial)
                Toggle("AirPods Transparency", isOn: $app.uiFeatureSet.airPodsTransparency)
                Toggle("AirPods Noise Cancel", isOn: $app.uiFeatureSet.airPodsNoiseCancel)
                Toggle("AirPods Conversation", isOn: $app.uiFeatureSet.airPodsConversation)
            }
            
            // MARK: - Connectivity (Features 441-460)
            Section("Connectivity") {
                Toggle("WiFi", isOn: $app.uiFeatureSet.wifiEnabled)
                Toggle("Cellular", isOn: $app.uiFeatureSet.cellularEnabled)
                Toggle("Bluetooth", isOn: $app.uiFeatureSet.bluetoothEnabled)
                Toggle("NFC", isOn: $app.uiFeatureSet.nfcEnabled)
                Toggle("GPS", isOn: $app.uiFeatureSet.gpsEnabled)
                Toggle("LTE", isOn: $app.uiFeatureSet.lteEnabled)
                Toggle("LTE Advanced", isOn: $app.uiFeatureSet.lteAdvanced)
                Toggle("LTE Cat 16", isOn: $app.uiFeatureSet.lteCat16)
                Toggle("LTE Cat 18", isOn: $app.uiFeatureSet.lteCat18)
                Toggle("LTE Cat 19", isOn: $app.uiFeatureSet.lteCat19)
                Toggle("LTE Cat 20", isOn: $app.uiFeatureSet.lteCat20)
                Toggle("Carrier Aggregation", isOn: $app.uiFeatureSet.carrierAggregation)
                Toggle("MIMO", isOn: $app.uiFeatureSet.mimoEnabled)
                Toggle("Beamforming", isOn: $app.uiFeatureSet.beamforming)
                Toggle("WiFi 6", isOn: $app.uiFeatureSet.wifi6Enabled)
                Toggle("WiFi 6E", isOn: $app.uiFeatureSet.wifi6eEnabled)
                Toggle("WiFi 7", isOn: $app.uiFeatureSet.wifi7Enabled)
                Toggle("Ethernet over USB", isOn: $app.uiFeatureSet.ethernetOverUsb)
                Toggle("Tethering", isOn: $app.uiFeatureSet.tetheringEnabled)
                Toggle("Hotspot", isOn: $app.uiFeatureSet.hotspotEnabled)
                Toggle("USB Debugging", isOn: $app.uiFeatureSet.usbDebugging)
                Toggle("ADB", isOn: $app.uiFeatureSet.adbEnabled)
            }
            
            // MARK: - Storage & Data (Features 461-480)
            Section("Storage & Data") {
                Toggle("Local Storage", isOn: $app.uiFeatureSet.localStorageEnabled)
                Toggle("Session Storage", isOn: $app.uiFeatureSet.sessionStorageEnabled)
                Toggle("IndexedDB", isOn: $app.uiFeatureSet.indexedDbEnabled)
                Toggle("WebSQL", isOn: $app.uiFeatureSet.webSqlEnabled)
                Toggle("Application Cache", isOn: $app.uiFeatureSet.applicationCacheEnabled)
                Toggle("Service Worker", isOn: $app.uiFeatureSet.serviceWorkerEnabled)
                Toggle("Shared Worker", isOn: $app.uiFeatureSet.sharedWorkerEnabled)
                Toggle("Dedicated Worker", isOn: $app.uiFeatureSet.dedicatedWorkerEnabled)
                Toggle("Cache Storage", isOn: $app.uiFeatureSet.cacheStorageEnabled)
                Toggle("Cookie Storage", isOn: $app.uiFeatureSet.cookieStorageEnabled)
                HStack {
                    Text("Local Storage Quota (MB)")
                    Spacer()
                    TextField("0", text: Binding(
                        get: { "\(app.uiFeatureSet.localStorageQuota)" },
                        set: { app.uiFeatureSet.localStorageQuota = Int($0) ?? 0 }
                    ))
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.trailing)
                }
                HStack {
                    Text("IndexedDB Quota (MB)")
                    Spacer()
                    TextField("0", text: Binding(
                        get: { "\(app.uiFeatureSet.indexedDbQuota)" },
                        set: { app.uiFeatureSet.indexedDbQuota = Int($0) ?? 0 }
                    ))
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.trailing)
                }
                HStack {
                    Text("Cache Storage Quota (MB)")
                    Spacer()
                    TextField("0", text: Binding(
                        get: { "\(app.uiFeatureSet.cacheStorageQuota)" },
                        set: { app.uiFeatureSet.cacheStorageQuota = Int($0) ?? 0 }
                    ))
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.trailing)
                }
                HStack {
                    Text("Cookie Quota (MB)")
                    Spacer()
                    TextField("0", text: Binding(
                        get: { "\(app.uiFeatureSet.cookieQuota)" },
                        set: { app.uiFeatureSet.cookieQuota = Int($0) ?? 0 }
                    ))
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.trailing)
                }
                Toggle("Data Persistence", isOn: $app.uiFeatureSet.dataPersistence)
                Toggle("Auto Save", isOn: $app.uiFeatureSet.autoSaveEnabled)
                Toggle("Auto Backup", isOn: $app.uiFeatureSet.autoBackupEnabled)
                Toggle("Auto Restore", isOn: $app.uiFeatureSet.autoRestoreEnabled)
                Toggle("Data Compression", isOn: $app.uiFeatureSet.dataCompression)
                Toggle("Data Encryption at Rest", isOn: $app.uiFeatureSet.dataEncryptionAtRest)
                Toggle("Secure Delete", isOn: $app.uiFeatureSet.secureDelete)
            }
            
            // MARK: - Advanced / Experimental (Features 481-500)
            Section("Advanced / Experimental") {
                Toggle("Experimental Features", isOn: $app.uiFeatureSet.experimentalFeatures)
                Toggle("Developer Tools", isOn: $app.uiFeatureSet.developerTools)
                Toggle("Remote Debugging", isOn: $app.uiFeatureSet.remoteDebugging)
                Toggle("Web Inspector", isOn: $app.uiFeatureSet.webInspector)
                Toggle("JavaScript Console", isOn: $app.uiFeatureSet.javascriptConsole)
                Toggle("Network Tab", isOn: $app.uiFeatureSet.networkTab)
                Toggle("Elements Tab", isOn: $app.uiFeatureSet.elementsTab)
                Toggle("Sources Tab", isOn: $app.uiFeatureSet.sourcesTab)
                Toggle("Performance Tab", isOn: $app.uiFeatureSet.performanceTab)
                Toggle("Memory Tab", isOn: $app.uiFeatureSet.memoryTab)
                Toggle("Application Tab", isOn: $app.uiFeatureSet.applicationTab)
                Toggle("Security Tab", isOn: $app.uiFeatureSet.securityTab)
                Toggle("Audits Tab", isOn: $app.uiFeatureSet.auditsTab)
                Toggle("Lighthouse Tab", isOn: $app.uiFeatureSet.lighthouseTab)
                Toggle("Coverage Tab", isOn: $app.uiFeatureSet.coverageTab)
                Toggle("Recorder Tab", isOn: $app.uiFeatureSet.recorderTab)
                Toggle("Animations Tab", isOn: $app.uiFeatureSet.animationsTab)
                Toggle("Layers Tab", isOn: $app.uiFeatureSet.layersTab)
                Toggle("Rendering Tab", isOn: $app.uiFeatureSet.renderingTab)
                Toggle("Experimental Web Features", isOn: $app.uiFeatureSet.experimentalWebFeatures)
                Toggle("WebAssembly", isOn: $app.uiFeatureSet.webAssemblyEnabled)
                Toggle("WebGL", isOn: $app.uiFeatureSet.webGLEnabled)
                Toggle("WebGPU", isOn: $app.uiFeatureSet.webGPUEnabled)
                Toggle("WebRTC", isOn: $app.uiFeatureSet.webRTCEnabled)
                Toggle("Web USB", isOn: $app.uiFeatureSet.webUSBEnabled)
                Toggle("Web Bluetooth", isOn: $app.uiFeatureSet.webBluetoothEnabled)
                Toggle("Web Serial", isOn: $app.uiFeatureSet.webSerialEnabled)
                Toggle("Web HID", isOn: $app.uiFeatureSet.webHidEnabled)
                Toggle("Web NFC", isOn: $app.uiFeatureSet.webNFCEnabled)
                Toggle("Web MIDI", isOn: $app.uiFeatureSet.webMidiEnabled)
            }
        }
        .navigationTitle("Features")
        .navigationBarTitleDisplayMode(.inline)
    }
}






