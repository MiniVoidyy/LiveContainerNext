//
//  LCAppFeatures.swift
//  LiveContainerSwiftUI
//
//  Feature toggles per-app: 500 features across all LC fork categories
//

import Foundation
import SwiftUI

// MARK: - Per-App Feature Flags (500 features)
struct LCAppFeatureSet: Codable, Equatable {
    
    // MARK: - UI / UX (Features 1-20)
    var viewModeList: Bool = true
    var viewModeGrid: Bool = false
    var compactSpacing: Bool = false
    var showAppBadges: Bool = true
    var showLaunchCounts: Bool = false
    var showAppSize: Bool = false
    var showAppVersion: Bool = true
    var showBundleId: Bool = false
    var showDeveloperName: Bool = false
    var showAppIconOnHome: Bool = true
    var hideSystemApps: Bool = false
    var hideContainerApps: Bool = false
    var sortByName: Bool = true
    var sortByDate: Bool = false
    var sortBySize: Bool = false
    var sortByLaunchCount: Bool = false
    var darkMode: Bool = false
    var lightMode: Bool = false
    var systemTheme: Bool = true
    var fontSizeLarge: Bool = false
    
    // MARK: - Security / Passcode (Features 21-40)
    var requirePasscode: Bool = false
    var requireBiometric: Bool = false
    var autoLockMinutes: Int = 0
    var hideFromList: Bool = false
    var fakeCrashEnabled: Bool = false
    var networkAccessAllowed: Bool = true
    var locationAccessAllowed: Bool = true
    var cameraAccessAllowed: Bool = true
    var microphoneAccessAllowed: Bool = true
    var contactsAccessAllowed: Bool = true
    var dataEncryptionEnabled: Bool = false
    var dontSign: Bool = false
    var jailbreakDetectionBypass: Bool = false
    var antiTamperEnabled: Bool = false
    var secureEnclaveEnabled: Bool = false
    var keychainProtectionEnabled: Bool = false
    var sandboxEnforcement: Bool = true
    var entitlementCheck: Bool = false
    var codeSignatureValidation: Bool = true
    var runtimeProtection: Bool = false
    
    // MARK: - Performance (Features 41-60)
    var hibernationEnabled: Bool = false
    var memoryLimitMB: Int = 0
    var cpuPriority: Int = 1
    var batteryOptimization: Bool = false
    var launchTimeTracking: Bool = true
    var gpuAcceleration: Bool = true
    var metalEnabled: Bool = true
    var threadPriorityBoost: Bool = false
    var ioPriorityHigh: Bool = false
    var prewarmApp: Bool = false
    var cacheWarmup: Bool = false
    var lazyLoading: Bool = true
    var backgroundTermination: Bool = false
    var memoryCompression: Bool = false
    var zramEnabled: Bool = false
    var swapDisabled: Bool = false
    var cpuAffinity: Bool = false
    var gpuAffinity: Bool = false
    var thermalThrottlingBypass: Bool = false
    
    // MARK: - Integration (Features 61-80)
    var siriShortcutEnabled: Bool = false
    var widgetEnabled: Bool = false
    var shareExtensionTarget: Bool = false
    var urlSchemeHandler: Bool = false
    var shortcutsAppIntegration: Bool = false
    var handoffEnabled: Bool = false
    var universalLinksEnabled: Bool = false
    var universalClipboard: Bool = false
    var airDropReceiver: Bool = false
    var airDropSender: Bool = false
    var continuityCamera: Bool = false
    var sidecarEnabled: Bool = false
    var appleWatchIntegration: Bool = false
    var carPlayEnabled: Bool = false
    var homeKitIntegration: Bool = false
    var healthKitIntegration: Bool = false
    var cloudKitSync: Bool = true
    var appGroupSync: Bool = true
    var keychainSync: Bool = true
    var iCloudSync: Bool = true
    
    // MARK: - Developer / Debug (Features 81-100)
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
    var verboseLogging: Bool = false
    var networkInspector: Bool = false
    var httpInterceptor: Bool = false
    var sslPinningBypass: Bool = false
    var certificateTrustBypass: Bool = false
    var methodSwizzling: Bool = false
    var classDump: Bool = false
    var selectorTracing: Bool = false
    var messageTracing: Bool = false
    var objectGraphInspector: Bool = false
    
    // MARK: - Media & Input (Features 101-120)
    var volumeLimitPercent: Int = 100
    var rotationLock: Bool = false
    var hapticFeedbackEnabled: Bool = true
    var brightnessLimitPercent: Int = 100
    var adBlockingEnabled: Bool = false
    var audioRouteOverride: Bool = false
    var microphoneMute: Bool = false
    var cameraMute: Bool = false
    var speakerForceOn: Bool = false
    var headphoneDetectionBypass: Bool = false
    var bluetoothAudioPriority: Bool = false
    var spatialAudioEnabled: Bool = false
    var dolbyAtmosEnabled: Bool = false
    var equalizerEnabled: Bool = false
    var bassBoost: Bool = false
    var surroundSound: Bool = false
    var noiseCancellation: Bool = false
    var transparencyMode: Bool = false
    var inputGainBoost: Bool = false
    var outputVolumeBoost: Bool = false
    
    // MARK: - Privacy & Network (Features 121-140)
    var locationSpoofingEnabled: Bool = false
    var vpnEnabled: Bool = false
    var analyticsBlockingEnabled: Bool = false
    var inAppPurchaseBlocked: Bool = false
    var proxyEnabled: Bool = false
    var dnsOverHttps: Bool = false
    var dnsOverTls: Bool = false
    var customDnsServer: Bool = false
    var adBlockAtNetworkLevel: Bool = false
    var trackerBlocking: Bool = false
    var fingerprintBlocking: Bool = false
    var cookieBlocking: Bool = false
    var referrerBlocking: Bool = false
    var userAgentSpoofing: Bool = false
    var languageSpoofing: Bool = false
    var timezoneSpoofing: Bool = false
    var localeSpoofing: Bool = false
    var carrierSpoofing: Bool = false
    var mccMncSpoofing: Bool = false
    
    // MARK: - Lifecycle & Cloning (Features 141-160)
    var autoLaunchEnabled: Bool = false
    var usageTimeLimitMinutes: Int = 0
    var appCloningEnabled: Bool = false
    var customAppIconEnabled: Bool = false
    var appTintColor: String = ""
    var appExpirationDate: Date? = nil
    var backgroundAppRefreshEnabled: Bool = true
    var locationAlwaysAllowEnabled: Bool = false
    var notificationPermissionEnabled: Bool = true
    var backgroundLocationEnabled: Bool = false
    var backgroundAudioEnabled: Bool = false
    var backgroundFetchEnabled: Bool = false
    var backgroundProcessingEnabled: Bool = false
    var remoteNotificationsEnabled: Bool = false
    var voipEnabled: Bool = false
    var nfcBackgroundEnabled: Bool = false
    var bluetoothBackgroundEnabled: Bool = false
    var accessoryBackgroundEnabled: Bool = false
    var backgroundAppTermination: Bool = false
    var autoRestartOnCrash: Bool = false
    
    // MARK: - App Clips & Store (Features 161-180)
    var appClipsAutoCreateEnabled: Bool = false
    var analyticsDisableEnabled: Bool = false
    var inAppPurchaseSpoofing: Bool = false
    var receiptValidationBypass: Bool = false
    var storeKitSandbox: Bool = false
    var subscriptionBypass: Bool = false
    var trialReset: Bool = false
    var appStoreRegionSpoofing: Bool = false
    var testFlightIntegration: Bool = false
    var enterpriseDistribution: Bool = false
    var adhocDistribution: Bool = false
    var sideStoreIntegration: Bool = false
    var altStoreIntegration: Bool = false
    var sideloadingEnabled: Bool = false
    var autoUpdateEnabled: Bool = false
    var updateCheckInterval: Int = 24
    var deltaUpdates: Bool = false
    var appThinning: Bool = true
    var onDemandResources: Bool = false
    
    // MARK: - Siri & Data (Features 181-200)
    var siriSearchIntegrationEnabled: Bool = false
    var lowDataModeEnabled: Bool = false
    var energySaverModeEnabled: Bool = false
    var fileAccessControlEnabled: Bool = false
    var microphoneAccessPerAppEnabled: Bool = true
    var contactsReadOnly: Bool = false
    var calendarReadOnly: Bool = false
    var photosReadOnly: Bool = false
    var healthDataReadOnly: Bool = false
    var locationReadOnly: Bool = false
    var cameraReadOnly: Bool = false
    var microphoneReadOnly: Bool = false
    var speechRecognitionOptOut: Bool = false
    var dictationOptOut: Bool = false
    var typingDataOptOut: Bool = false
    var crashReportOptOut: Bool = false
    var diagnosticOptOut: Bool = false
    var personalizedAdsOptOut: Bool = false
    var dataBrokerOptOut: Bool = false
    var thirdPartySharingBlocked: Bool = false
    
    // MARK: - System & Sync (Features 201-220)
    var screenTimeLimitsEnabled: Bool = false
    var atsBypassEnabled: Bool = false
    var clearAppCacheOnExit: Bool = false
    var clearCookiesOnExit: Bool = false
    var clearLocalStorageOnExit: Bool = false
    var clearIndexedDBOnExit: Bool = false
    var clearWebSQLOnExit: Bool = false
    var clearCacheOnLaunch: Bool = false
    var disableAutoUpdates: Bool = false
    var disableBackgroundRefresh: Bool = false
    var disableLocationServices: Bool = false
    var disableMotionSensors: Bool = false
    var disableOrientationSensors: Bool = false
    var disableProximitySensor: Bool = false
    var disableAmbientLightSensor: Bool = false
    var disableBarometer: Bool = false
    var disableGyroscope: Bool = false
    var disableAccelerometer: Bool = false
    var disableMagnetometer: Bool = false
    var disableFaceID: Bool = false
    var disableTouchID: Bool = false
    
    // MARK: - JIT & Signing (Features 221-240)
    var jitEnabled: Bool = false
    var jitWaitForVpn: Bool = false
    var jitPairingFileEnabled: Bool = false
    var jitCustomScriptEnabled: Bool = false
    var jitLaunchScriptJs: String = ""
    var classicMode: Bool = false
    var is32bit: Bool = false
    var is32bitEmulator: Bool = false
    var selected32bitEmulator: String = ""
    var spoofSDKVersion: Bool = false
    var forceResignOnLaunch: Bool = false
    var skipCodeSigning: Bool = false
    var adHocSigning: Bool = false
    var enterpriseSigning: Bool = false
    var developerSigning: Bool = false
    var autoSigning: Bool = true
    var resignOnLaunch: Bool = false
    var verifySignature: Bool = true
    var skipVerification: Bool = false
    var temporarySigning: Bool = false
    
    // MARK: - Multitasking (Features 241-260)
    var multitaskMode: Bool = false
    var multitaskGuestApp: Bool = false
    var splitViewEnabled: Bool = false
    var slideOverEnabled: Bool = false
    var pictureInPicture: Bool = false
    var stageManagerEnabled: Bool = false
    var externalDisplaySupport: Bool = false
    var keyboardSupport: Bool = false
    var mouseSupport: Bool = false
    var trackpadSupport: Bool = false
    var gameControllerSupport: Bool = false
    var touchBarSupport: Bool = false
    var forceTouchSupport: Bool = false
    var hoverEffectSupport: Bool = false
    var windowResizing: Bool = false
    var windowSnapping: Bool = false
    var windowTiling: Bool = false
    var windowGrouping: Bool = false
    var windowTabbing: Bool = false
    var windowStacking: Bool = false
    
    // MARK: - File System (Features 261-280)
    var fileSharingEnabled: Bool = false
    var documentsAccess: Bool = false
    var tmpAccess: Bool = false
    var libraryAccess: Bool = false
    var cachesAccess: Bool = false
    var preferencesAccess: Bool = false
    var keychainAccess: Bool = false
    var cookiesAccess: Bool = false
    var databaseAccess: Bool = false
    var realmAccess: Bool = false
    var coreDataAccess: Bool = false
    var sqliteAccess: Bool = false
    var fileProviderAccess: Bool = false
    var iCloudDriveAccess: Bool = false
    var dropboxIntegration: Bool = false
    var googleDriveIntegration: Bool = false
    var onedriveIntegration: Bool = false
    var boxIntegration: Bool = false
    var ftpSupport: Bool = false
    var smbSupport: Bool = false
    var webdavSupport: Bool = false
    
    // MARK: - Networking (Features 281-300)
    var http2Enabled: Bool = true
    var http3Enabled: Bool = false
    var websocketEnabled: Bool = false
    var grpcEnabled: Bool = false
    var graphqlEnabled: Bool = false
    var restApiEnabled: Bool = false
    var soapEnabled: Bool = false
    var xmlRpcEnabled: Bool = false
    var jsonRpcEnabled: Bool = false
    var websocketClient: Bool = false
    var sseClient: Bool = false
    var longPolling: Bool = false
    var websocketServer: Bool = false
    var httpServer: Bool = false
    var httpsServer: Bool = false
    var proxyAutoConfig: Bool = false
    var proxyPacUrl: String = ""
    var proxyDirect: Bool = false
    var proxyAuto: Bool = false
    var proxyManual: Bool = false
    var socksProxy: Bool = false
    var httpProxy: Bool = false
    var httpsProxy: Bool = false
    var noProxyDomains: String = ""
    
    // MARK: - Localization (Features 301-320)
    var enLocale: Bool = true
    var frLocale: Bool = false
    var deLocale: Bool = false
    var esLocale: Bool = false
    var itLocale: Bool = false
    var jaLocale: Bool = false
    var koLocale: Bool = false
    var zhLocale: Bool = false
    var ruLocale: Bool = false
    var ptLocale: Bool = false
    var nlLocale: Bool = false
    var plLocale: Bool = false
    var trLocale: Bool = false
    var arLocale: Bool = false
    var hiLocale: Bool = false
    var thLocale: Bool = false
    var viLocale: Bool = false
    var idLocale: Bool = false
    var msLocale: Bool = false
    var tlLocale: Bool = false
    
    // MARK: - Accessibility (Features 321-340)
    var voiceOverEnabled: Bool = false
    var switchControlEnabled: Bool = false
    var assistiveTouch: Bool = false
    var voiceControl: Bool = false
    var dictationEnabled: Bool = false
    var speakSelection: Bool = false
    var speakScreen: Bool = false
    var reduceMotion: Bool = false
    var reduceTransparency: Bool = false
    var increaseContrast: Bool = false
    var boldText: Bool = false
    var largerText: Bool = false
    var buttonShapes: Bool = false
    var labelsOn: Bool = false
    var darkenColors: Bool = false
    var reduceWhitePoint: Bool = false
    var invertColors: Bool = false
    var grayscale: Bool = false
    var colorFilters: Bool = false
    var smartInvert: Bool = false
    var classicInvert: Bool = false
    var zoomEnabled: Bool = false
    
    // MARK: - Media Playback (Features 341-360)
    var backgroundAudioPlayback: Bool = false
    var pictureInPictureVideo: Bool = false
    var airPlayReceiver: Bool = false
    var airPlaySender: Bool = false
    var chromecastSupport: Bool = false
    var dlnaSupport: Bool = false
    var miracastSupport: Bool = false
    var hdmiOutput: Bool = false
    var vgaOutput: Bool = false
    var displayPortOutput: Bool = false
    var thunderboltOutput: Bool = false
    var usbAudio: Bool = false
    var bluetoothAudio: Bool = false
    var wiredHeadset: Bool = false
    var wirelessHeadset: Bool = false
    var builtInSpeakers: Bool = true
    var microphoneInput: Bool = true
    var lineInInput: Bool = false
    var digitalAudioOut: Bool = false
    var analogAudioOut: Bool = false
    var midiSupport: Bool = false
    
    // MARK: - Sensors (Features 361-380)
    var accelerometerAccess: Bool = true
    var gyroscopeAccess: Bool = true
    var magnetometerAccess: Bool = true
    var barometerAccess: Bool = true
    var proximityAccess: Bool = true
    var ambientLightAccess: Bool = true
    var hallEffectAccess: Bool = false
    var temperatureAccess: Bool = false
    var humidityAccess: Bool = false
    var pressureAccess: Bool = false
    var uvAccess: Bool = false
    var heartRateAccess: Bool = false
    var bloodOxygenAccess: Bool = false
    var ecgAccess: Bool = false
    var bloodPressureAccess: Bool = false
    var glucoseAccess: Bool = false
    var sleepTracking: Bool = false
    var stepTracking: Bool = false
    var distanceTracking: Bool = false
    var calorieTracking: Bool = false
    var floorTracking: Bool = false
    
    // MARK: - Location (Features 381-400)
    var gpsAccess: Bool = true
    var glonassAccess: Bool = false
    var galileoAccess: Bool = false
    var beidouAccess: Bool = false
    var qzssAccess: Bool = false
    var cellTowerLocation: Bool = false
    var wifiLocation: Bool = false
    var bluetoothLocation: Bool = false
    var ipGeolocation: Bool = false
    var compassAccess: Bool = true
    var headingAccess: Bool = true
    var altitudeAccess: Bool = true
    var speedAccess: Bool = true
    var courseAccess: Bool = true
    var floorAccess: Bool = false
    var regionMonitoring: Bool = false
    var beaconMonitoring: Bool = false
    var geofencing: Bool = false
    var visitMonitoring: Bool = false
    var significantLocationChange: Bool = false
    
    // MARK: - Camera & Photos (Features 401-420)
    var cameraAccess: Bool = true
    var cameraFlash: Bool = false
    var cameraHdr: Bool = true
    var cameraNightMode: Bool = false
    var cameraPortraitMode: Bool = false
    var cameraPanorama: Bool = false
    var cameraSloMo: Bool = false
    var cameraTimeLapse: Bool = false
    var cameraVideo4K: Bool = false
    var cameraVideo1080p: Bool = true
    var cameraVideo720p: Bool = false
    var cameraFrontRearSwitch: Bool = false
    var cameraZoom: Bool = false
    var cameraFocusLock: Bool = false
    var cameraExposureLock: Bool = false
    var cameraWhiteBalanceLock: Bool = false
    var photoLibraryAccess: Bool = true
    var photoLibraryWrite: Bool = false
    var photoLibraryReadOnly: Bool = false
    var iCloudPhotos: Bool = false
    var sharedAlbums: Bool = false
    
    // MARK: - Audio (Features 421-440)
    var microphoneAccess: Bool = true
    var microphoneNoiseReduction: Bool = false
    var microphoneEchoCancellation: Bool = false
    var microphoneAutoGain: Bool = true
    var microphoneStereo: Bool = false
    var microphoneSurround: Bool = false
    var speakerOutput: Bool = true
    var speakerStereo: Bool = false
    var speakerSurround: Bool = false
    var headphoneOutput: Bool = false
    var lineOutOutput: Bool = false
    var opticalOut: Bool = false
    var hdmiAudioOut: Bool = false
    var bluetoothHfp: Bool = false
    var bluetoothA2dp: Bool = false
    var bluetoothLeAudio: Bool = false
    var airPodsSpatial: Bool = false
    var airPodsTransparency: Bool = false
    var airPodsNoiseCancel: Bool = false
    var airPodsConversation: Bool = false
    
    // MARK: - Connectivity (Features 441-460)
    var wifiEnabled: Bool = true
    var cellularEnabled: Bool = true
    var bluetoothEnabled: Bool = true
    var nfcEnabled: Bool = false
    var gpsEnabled: Bool = true
    var lteEnabled: Bool = true
    var lteAdvanced: Bool = false
    var lteCat16: Bool = false
    var lteCat18: Bool = false
    var lteCat19: Bool = false
    var lteCat20: Bool = false
    var carrierAggregation: Bool = false
    var mimoEnabled: Bool = false
    var beamforming: Bool = false
    var wifi6Enabled: Bool = false
    var wifi6eEnabled: Bool = false
    var wifi7Enabled: Bool = false
    var ethernetOverUsb: Bool = false
    var tetheringEnabled: Bool = false
    var hotspotEnabled: Bool = false
    var usbDebugging: Bool = false
    var adbEnabled: Bool = false
    
    // MARK: - Storage & Data (Features 461-480)
    var localStorageEnabled: Bool = true
    var sessionStorageEnabled: Bool = true
    var indexedDbEnabled: Bool = true
    var webSqlEnabled: Bool = false
    var applicationCacheEnabled: Bool = false
    var serviceWorkerEnabled: Bool = false
    var sharedWorkerEnabled: Bool = false
    var dedicatedWorkerEnabled: Bool = false
    var cacheStorageEnabled: Bool = true
    var cookieStorageEnabled: Bool = true
    var localStorageQuota: Int = 0
    var indexedDbQuota: Int = 0
    var cacheStorageQuota: Int = 0
    var cookieQuota: Int = 0
    var dataPersistence: Bool = true
    var autoSaveEnabled: Bool = true
    var autoBackupEnabled: Bool = false
    var autoRestoreEnabled: Bool = false
    var dataCompression: Bool = false
    var dataEncryptionAtRest: Bool = false
    var secureDelete: Bool = false
    
    // MARK: - Advanced / Experimental (Features 481-500)
    var experimentalFeatures: Bool = false
    var developerTools: Bool = false
    var remoteDebugging: Bool = false
    var webInspector: Bool = false
    var javascriptConsole: Bool = false
    var networkTab: Bool = false
    var elementsTab: Bool = false
    var sourcesTab: Bool = false
    var performanceTab: Bool = false
    var memoryTab: Bool = false
    var applicationTab: Bool = false
    var securityTab: Bool = false
    var auditsTab: Bool = false
    var lighthouseTab: Bool = false
    var coverageTab: Bool = false
    var recorderTab: Bool = false
    var animationsTab: Bool = false
    var layersTab: Bool = false
    var renderingTab: Bool = false
    var experimentalWebFeatures: Bool = false
    var webAssemblyEnabled: Bool = true
    var webGLEnabled: Bool = true
    var webGPUEnabled: Bool = false
    var webRTCEnabled: Bool = false
    var webUSBEnabled: Bool = false
    var webBluetoothEnabled: Bool = false
    var webSerialEnabled: Bool = false
    var webHidEnabled: Bool = false
    var webNFCEnabled: Bool = false
    var webMidiEnabled: Bool = false
    
    // MARK: - AI / ML Features (Features 501-520)
    var aiAssistantEnabled: Bool = false
    var onDeviceMLEnabled: Bool = false
    var coreMLModelCompilation: Bool = false
    var visionFrameworkEnabled: Bool = false
    var naturalLanguageEnabled: Bool = false
    var speechRecognitionEnabled: Bool = false
    var soundAnalysisEnabled: Bool = false
    var sentimentAnalysisEnabled: Bool = false
    var textRecognitionEnabled: Bool = false
    var faceDetectionEnabled: Bool = false
    var bodyPoseDetectionEnabled: Bool = false
    var handPoseDetectionEnabled: Bool = false
    var animalPoseDetectionEnabled: Bool = false
    var objectDetectionEnabled: Bool = false
    var imageClassificationEnabled: Bool = false
    var barcodeDetectionEnabled: Bool = false
    var textDetectionEnabled: Bool = false
    var rectangleDetectionEnabled: Bool = false
    var horizonDetectionEnabled: Bool = false
    var customMLModelsEnabled: Bool = false
    
    // MARK: - Gaming Features (Features 521-540)
    var gameControllerHaptics: Bool = false
    var gameModeEnabled: Bool = false
    var metalFXUpscaling: Bool = false
    var variableRateShading: Bool = false
    var meshShaders: Bool = false
    var rayTracingEnabled: Bool = false
    var dlssEnabled: Bool = false
    var fsrEnabled: Bool = false
    var xessEnabled: Bool = false
    var hdrGamingEnabled: Bool = false
    var highRefreshRateGaming: Bool = false
    var lowLatencyMode: Bool = false
    var vsyncEnabled: Bool = true
    var tripleBuffering: Bool = false
    var framePacing: Bool = false
    var gpuFrequencyScaling: Bool = false
    var gameCenterIntegration: Bool = false
    var replayKitRecording: Bool = false
    var gameKitMatchmaking: Bool = false
    var gameKitLeaderboards: Bool = false
    
    // MARK: - Automation / Shortcuts (Features 541-560)
    var shortcutsAutomation: Bool = false
    var personalAutomation: Bool = false
    var homeAutomation: Bool = false
    var focusFilters: Bool = false
    var scheduledAutomation: Bool = false
    var locationBasedAutomation: Bool = false
    var nfcTagAutomation: Bool = false
    var bluetoothAutomation: Bool = false
    var wifiAutomation: Bool = false
    var timeOfDayAutomation: Bool = false
    var batteryStateAutomation: Bool = false
    var chargingAutomation: Bool = false
    var appLaunchAutomation: Bool = false
    var shortcutInputVariables: Bool = false
    var shortcutOutputVariables: Bool = false
    var shortcutDictionaries: Bool = false
    var shortcutLists: Bool = false
    var shortcutMenus: Bool = false
    var shortcutAlerts: Bool = false
    var shortcutNotifications: Bool = false
    
    // MARK: - Cloud / Backend (Features 561-580)
    var cloudKitDatabase: Bool = false
    var cloudKitSyncEngine: Bool = false
    var cloudKitSharing: Bool = false
    var cloudKitSubscriptions: Bool = false
    var cloudKitWebServices: Bool = false
    var firebaseAuthEnabled: Bool = false
    var firebaseFirestoreEnabled: Bool = false
    var firebaseStorageEnabled: Bool = false
    var firebaseMessagingEnabled: Bool = false
    var firebaseAnalyticsEnabled: Bool = false
    var firebaseCrashlyticsEnabled: Bool = false
    var firebasePerformanceEnabled: Bool = false
    var firebaseRemoteConfigEnabled: Bool = false
    var firebaseDynamicLinksEnabled: Bool = false
    var firebaseAppCheckEnabled: Bool = false
    var amplifyEnabled: Bool = false
    var awsS3Enabled: Bool = false
    var awsDynamoDBEnabled: Bool = false
    var awsLambdaEnabled: Bool = false
    var azureFunctionsEnabled: Bool = false
    
    // MARK: - Privacy / Anonymity (Features 581-600)
    var torEnabled: Bool = false
    var vpnAlwaysOn: Bool = false
    var dnsOverTor: Bool = false
    var proxyChainEnabled: Bool = false
    var macAddressRandomization: Bool = false
    var bluetoothAddressRandomization: Bool = false
    var wifiRandomization: Bool = false
    var carrierNameSpoofing: Bool = false
    var deviceNameSpoofing: Bool = false
    var modelIdentifierSpoofing: Bool = false
    var osVersionSpoofing: Bool = false
    var buildNumberSpoofing: Bool = false
    var udidSpoofing: Bool = false
    var advertisingIdentifierReset: Bool = false
    var advertisingTrackingOptOut: Bool = false
    var identifierForVendorReset: Bool = false
    var hardwareSerialSpoofing: Bool = false
    var bootTimeSpoofing: Bool = false
    var uptimeSpoofing: Bool = false
    var timezoneOffsetSpoofing: Bool = false
    
    // MARK: - Enterprise / MDM (Features 601-620)
    var mdmEnrollmentEnabled: Bool = false
    var mdmProfileInstallation: Bool = false
    var mdmAppConfiguration: Bool = false
    var mdmRemoteWipe: Bool = false
    var mdmRemoteLock: Bool = false
    var mdmLocationTracking: Bool = false
    var mdmDeviceInventory: Bool = false
    var mdmAppInventory: Bool = false
    var mdmCertificateManagement: Bool = false
    var mdmVPNConfiguration: Bool = false
    var mdmWiFiConfiguration: Bool = false
    var mdmEmailConfiguration: Bool = false
    var mdmExchangeConfiguration: Bool = false
    var mdmRestrictionsPayload: Bool = false
    var mdmPasscodePolicy: Bool = false
    var mdmOSUpdateManagement: Bool = false
    var mdmAppDistribution: Bool = false
    var mdmContentFiltering: Bool = false
    var mdmGlobalProxy: Bool = false
    var mdmSingleAppMode: Bool = false
    var mdmAutonomousSingleAppMode: Bool = false
    
    // MARK: - Developer / Productivity (Features 621-640)
    var xcodeIntegration: Bool = false
    var swiftPlaygroundsSupport: Bool = false
    var sourceControlIntegration: Bool = false
    var githubIntegration: Bool = false
    var gitlabIntegration: Bool = false
    var bitbucketIntegration: Bool = false
    var ciCdIntegration: Bool = false
    var testFlightAutomation: Bool = false
    var appStoreConnectAPI: Bool = false
    var notarizationService: Bool = false
    var codeSigningAutomation: Bool = false
    var provisioningProfileManagement: Bool = false
    var entitlementsManagement: Bool = false
    var frameworkEmbedding: Bool = false
    var xcframeworkSupport: Bool = false
    var swiftPackageManager: Bool = false
    var cocoapodsIntegration: Bool = false
    var carthageIntegration: Bool = false
    var mintPackageManager: Bool = false
    var homebrewIntegration: Bool = false
    
    // MARK: - Health / Fitness (Features 641-660)
    var healthKitWorkoutTracking: Bool = false
    var healthKitActivityRings: Bool = false
    var healthKitHeartRate: Bool = false
    var healthKitHeartRateVariability: Bool = false
    var healthKitVO2Max: Bool = false
    var healthKitRestingHeartRate: Bool = false
    var healthKitWalkingSteadiness: Bool = false
    var healthKitSleepTracking: Bool = false
    var healthKitMindfulness: Bool = false
    var healthKitNutrition: Bool = false
    var healthKitHydration: Bool = false
    var healthKitCycleTracking: Bool = false
    var healthKitSymptoms: Bool = false
    var healthKitVitals: Bool = false
    var healthKitLabs: Bool = false
    var healthKitImmunizations: Bool = false
    var healthKitMedications: Bool = false
    var healthKitAllergies: Bool = false
    var healthKitConditions: Bool = false
    var healthKitClinicalRecords: Bool = false
    
    // MARK: - AR / VR (Features 661-680)
    var arKitEnabled: Bool = false
    var arKitWorldTracking: Bool = false
    var arKitFaceTracking: Bool = false
    var arKitBodyTracking: Bool = false
    var arKitObjectDetection: Bool = false
    var arKitImageTracking: Bool = false
    var arKitPlaneDetection: Bool = false
    var arKitSceneReconstruction: Bool = false
    var arKitCollaboration: Bool = false
    var arKitPeopleOcclusion: Bool = false
    var realityKitEnabled: Bool = false
    var realityComposerEnabled: Bool = false
    var metalRayTracing: Bool = false
    var metalMeshShaders: Bool = false
    var metalTileShaders: Bool = false
    var metalComputeShaders: Bool = false
    var visionOSCompatibility: Bool = false
    var spatialComputingEnabled: Bool = false
    var immersiveSpaceEnabled: Bool = false
    var volumetricWindowEnabled: Bool = false
    
    // MARK: - Social / Communication (Features 681-700)
    var messagesIntegration: Bool = false
    var mailIntegration: Bool = false
    var facetimeIntegration: Bool = false
    var contactsIntegration: Bool = false
    var shareSheetIntegration: Bool = false
    var airDropIntegration: Bool = false
    var nearbyInteraction: Bool = false
    var multipeerConnectivity: Bool = false
    var gameKitVoiceChat: Bool = false
    var callKitIntegration: Bool = false
    var voipPushNotifications: Bool = false
    var pushKitIntegration: Bool = false
    var sipIntegration: Bool = false
    var webrtcIntegration: Bool = false
    var matrixIntegration: Bool = false
    var signalIntegration: Bool = false
    var telegramIntegration: Bool = false
    var discordIntegration: Bool = false
    var slackIntegration: Bool = false
    var teamsIntegration: Bool = false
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
    @Published var lockedApps: Set<String> = []
    @Published var pendingUnlock: String? = nil
    var passcodeHash: String? = nil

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
    var level: String
    var message: String
}
