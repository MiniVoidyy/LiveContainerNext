//
//  LCAppDebugView.swift
//  LiveContainerSwiftUI
//
//  Developer and debug tools UI (Features 41-50)
//

import SwiftUI

struct LCAppDebugView: View {
    @ObservedObject var app: LCAppModel
    @ObservedObject private var debugTools = LCAppDebugTools.shared
    
    @State private var selectedTab = 0
    
    var body: some View {
        VStack {
            Picker("", selection: $selectedTab) {
                Text("Crash Logs").tag(0)
                Text("Console").tag(1)
                Text("Sandbox Files").tag(2)
                Text("Keychain").tag(3)
                Text("Preferences").tag(4)
                Text("Frameworks").tag(5)
                Text("Binary Info").tag(6)
            }
            .pickerStyle(.segmented)
            .padding()
            
            Group {
                switch selectedTab {
                case 0: crashLogsView
                case 1: consoleView
                case 2: sandboxView
                case 3: keychainView
                case 4: preferencesView
                case 5: frameworksView
                case 6: binaryInfoView
                default: crashLogsView
                }
            }
        }
        .navigationTitle("Debug Tools")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Crash Logs
    private var crashLogsView: some View {
        let logs = LCAppStatsTracker.shared.crashLogs(for: app.appInfo.bundleIdentifier() ?? "")
        return Group {
            if logs.isEmpty {
                ContentUnavailableView("No Crash Logs", systemImage: "exclamationmark.triangle")
            } else {
                List(logs) { log in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(log.crashReason)
                            .font(.subheadline.weight(.medium))
                        Text(log.crashDate.formatted(date: .abbreviated, time: .shortened))
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                        Text(log.stackTrace)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundStyle(.secondary)
                            .lineLimit(3)
                    }
                }
            }
        }
    }
    
    // MARK: - Console
    private var consoleView: some View {
        Group {
            if debugTools.consoleLogs.isEmpty {
                ContentUnavailableView("No Console Logs", systemImage: "terminal")
            } else {
                List(debugTools.consoleLogs) { entry in
                    HStack {
                        Image(systemName: entry.level == "error" ? "exclamationmark.circle.fill" : entry.level == "warning" ? "triangle.fill" : "circle.fill")
                            .font(.caption2)
                            .foregroundStyle(entry.level == "error" ? .red : entry.level == "warning" ? .orange : .blue)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(entry.message)
                                .font(.caption)
                                .lineLimit(2)
                            Text(entry.timestamp.formatted(date: .omitted, time: .standard))
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                    }
                }
            }
        }
        .overlay(alignment: .bottomTrailing) {
            Button {
                debugTools.clearConsoleLogs()
            } label: {
                Image(systemName: "trash")
                    .foregroundStyle(.red)
            }
            .padding()
        }
    }
    
    // MARK: - Sandbox Files
    private var sandboxView: some View {
        Group {
            if debugTools.sandboxFiles.isEmpty {
                ContentUnavailableView("No Files", systemImage: "folder")
            } else {
                List(debugTools.sandboxFiles) { file in
                    HStack {
                        Image(systemName: file.isDirectory ? "folder" : "doc")
                            .foregroundStyle(file.isDirectory ? .blue : .secondary)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(file.name)
                                .font(.caption)
                            Text(file.path)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                        Spacer()
                        if let size = file.size {
                            Text(formatBytes(size))
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Keychain
    private var keychainView: some View {
        ContentUnavailableView("Keychain Viewer", systemImage: "key.fill", description: Text("Keychain access requires entitlements."))
    }
    
    // MARK: - Preferences
    private var preferencesView: some View {
        Group {
            if debugTools.preferenceEntries.isEmpty {
                ContentUnavailableView("No Preferences", systemImage: "gear")
            } else {
                List(debugTools.preferenceEntries) { entry in
                    HStack {
                        Text(entry.key)
                            .font(.caption)
                        Spacer()
                        Text(entry.value)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }
            }
        }
    }
    
    // MARK: - Frameworks
    private var frameworksView: some View {
        Group {
            if debugTools.frameworkDeps.isEmpty {
                ContentUnavailableView("No Frameworks", systemImage: "cube.box")
            } else {
                List(debugTools.frameworkDeps) { dep in
                    HStack {
                        Image(systemName: "cube.box")
                            .foregroundStyle(.secondary)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(dep.name)
                                .font(.caption)
                            Text(dep.path)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                        Spacer()
                    }
                }
            }
        }
    }
    
    // MARK: - Binary Info
    private var binaryInfoView: some View {
        Group {
            if let info = debugTools.binaryInfo {
                List {
                    HStack { Text("Architecture"); Spacer(); Text(info.architecture).foregroundStyle(.secondary) }
                    HStack { Text("Bundle ID"); Spacer(); Text(info.bundleIdentifier).foregroundStyle(.secondary) }
                    HStack { Text("Version"); Spacer(); Text(info.bundleShortVersion).foregroundStyle(.secondary) }
                    HStack { Text("Build"); Spacer(); Text(info.bundleVersion).foregroundStyle(.secondary) }
                    HStack { Text("Min OS"); Spacer(); Text(info.minimumOSVersion).foregroundStyle(.secondary) }
                    HStack { Text("Executable"); Spacer(); Text(info.executableName).foregroundStyle(.secondary) }
                    HStack { Text("Encrypted"); Spacer(); Text(info.isEncrypted ? "Yes" : "No").foregroundStyle(.secondary) }
                    HStack { Text("Signed"); Spacer(); Text(info.isSigned ? "Yes" : "No").foregroundStyle(.secondary) }
                    if let identity = info.signingIdentity {
                        HStack { Text("Identity"); Spacer(); Text(identity).foregroundStyle(.secondary) }
                    }
                }
            } else {
                ContentUnavailableView("No Binary Info", systemImage: "doc.text")
            }
        }
    }
    
    private func formatBytes(_ bytes: Int64) -> String {
        if bytes < 1024 { return "\(bytes) B" }
        if bytes < 1024 * 1024 { return String(format: "%.1f KB", Double(bytes) / 1024) }
        if bytes < 1024 * 1024 * 1024 { return String(format: "%.1f MB", Double(bytes) / (1024 * 1024)) }
        return String(format: "%.1f GB", Double(bytes) / (1024 * 1024 * 1024))
    }
}
