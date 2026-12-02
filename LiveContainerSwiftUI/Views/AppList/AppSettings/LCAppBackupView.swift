//
//  LCAppBackupView.swift
//  LiveContainerSwiftUI
//
//  App backup and restore UI
//

import SwiftUI

struct LCAppBackupView: View {
    @ObservedObject var app: LCAppModel
    @ObservedObject private var backupManager = LCAppBackupManager.shared
    
    @State private var showingBackupOptions = false
    @State private var includesData = true
    @State private var includesSettings = true
    
    var body: some View {
        Form {
            Section("Backups for \(app.appInfo.displayName())") {
                if backupManager.backups.filter({ $0.appBundleId == app.appInfo.bundleIdentifier() }).isEmpty {
                    if #available(iOS 17.0, *) {
                        ContentUnavailableView(
                            "No Backups",
                            systemImage: "arrow.down.circle",
                            description: Text("Create a backup to save this app's data and settings.")
                        )
                    } else {
                        VStack(spacing: 12) {
                            Image(systemName: "arrow.down.circle")
                                .font(.system(size: 50))
                                .foregroundStyle(.secondary)
                            Text("No Backups")
                                .font(.headline)
                            Text("Create a backup to save this app's data and settings.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                } else {
                    let appBackups = backupManager.backups.filter { $0.appBundleId == app.appInfo.bundleIdentifier() }
                    ForEach(appBackups) { backup in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(backup.appName)
                                    .font(.subheadline.weight(.medium))
                                Spacer()
                                Text(backup.backupDate.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            HStack {
                                Text(formatBytes(backup.sizeBytes))
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                                Spacer()
                                if backup.includesData {
                                    Image(systemName: "externaldrive.fill")
                                        .foregroundStyle(.blue)
                                        .font(.caption2)
                                }
                                if backup.includesSettings {
                                    Image(systemName: "gear")
                                        .foregroundStyle(.green)
                                        .font(.caption2)
                                }
                            }
                            Button("Restore") {
                                backupManager.restore(from: backup)
                            }
                            .buttonStyle(.borderless)
                            .foregroundStyle(.blue)
                        }
                        .padding(.vertical, 4)
                        .swipeActions {
                            Button("Delete", role: .destructive) {
                                backupManager.deleteBackup(backup)
                            }
                        }
                    }
                }
            }
            
            Section("Create Backup") {
                Toggle("Include App Data", isOn: $includesData)
                Toggle("Include Settings", isOn: $includesSettings)
                
                Button {
                    showingBackupOptions = true
                } label: {
                    HStack {
                        Image(systemName: "arrow.down.to.disk")
                        Text("Create Backup")
                    }
                }
                .disabled(backupManager.isBackingUp)
                .overlay {
                    if backupManager.isBackingUp {
                        ProgressView()
                    }
                }
                
                if backupManager.isBackingUp {
                    ProgressView("Backing up...", value: backupManager.backupProgress)
                }
                
                if let error = backupManager.backupError {
                    Text(error)
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }
        }
        .navigationTitle("Backup")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Create Backup", isPresented: $showingBackupOptions) {
            Button("Cancel", role: .cancel) {}
            Button("Backup") {
                backupManager.backup(
                    appBundleId: app.appInfo.bundleIdentifier() ?? "",
                    appName: app.appInfo.displayName(),
                    includesData: includesData,
                    includesSettings: includesSettings
                )
            }
        } message: {
            Text("This will create a backup of the app and its data.")
        }
    }
    
    private func formatBytes(_ bytes: Int64) -> String {
        if bytes < 1024 { return "\(bytes) B" }
        if bytes < 1024 * 1024 { return String(format: "%.1f KB", Double(bytes) / 1024) }
        if bytes < 1024 * 1024 * 1024 { return String(format: "%.1f MB", Double(bytes) / (1024 * 1024)) }
        return String(format: "%.1f GB", Double(bytes) / (1024 * 1024 * 1024))
    }
}
