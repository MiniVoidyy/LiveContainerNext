//
//  LCAppStatsView.swift
//  LiveContainerSwiftUI
//
//  Usage statistics for an individual app (Feature 35)
//

import SwiftUI

struct LCAppStatsView: View {
    @ObservedObject var app: LCAppModel
    @State private var stats: LCAppUsageStats = LCAppUsageStats()
    
    var body: some View {
        Form {
            Section("Overview") {
                HStack {
                    Text("Launch Count")
                    Spacer()
                    Text("\(stats.launchCount)")
                        .foregroundStyle(.secondary)
                }
                HStack {
                    Text("Total Launch Time")
                    Spacer()
                    Text(formatTime(stats.totalLaunchTime))
                        .foregroundStyle(.secondary)
                }
                HStack {
                    Text("Average Launch Time")
                    Spacer()
                    Text(formatTime(stats.averageLaunchTime))
                        .foregroundStyle(.secondary)
                }
                HStack {
                    Text("Crash Count")
                    Spacer()
                    Text("\(stats.crashCount)")
                        .foregroundStyle(stats.crashCount > 0 ? .red : .secondary)
                }
                
                if let firstLaunch = stats.firstLaunchDate {
                    HStack {
                        Text("First Launch")
                        Spacer()
                        Text(firstLaunch.formatted(date: .abbreviated, time: .shortened))
                            .foregroundStyle(.secondary)
                    }
                }
                if let lastLaunch = stats.lastLaunchDate {
                    HStack {
                        Text("Last Launch")
                        Spacer()
                        Text(lastLaunch.formatted(date: .abbreviated, time: .shortened))
                            .foregroundStyle(.secondary)
                    }
                }
                if let lastCrash = stats.lastCrashDate {
                    HStack {
                        Text("Last Crash")
                        Spacer()
                        Text(lastCrash.formatted(date: .abbreviated, time: .shortened))
                            .foregroundStyle(.red)
                    }
                }
            }
            
            Section {
                Button("Reset Statistics", role: .destructive) {
                    LCAppStatsTracker.shared.resetStats(for: app.appInfo.bundleIdentifier() ?? "")
                    stats = LCAppUsageStats()
                }
            }
        }
        .navigationTitle("Statistics")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            stats = LCAppStatsTracker.shared.stats(for: app.appInfo.bundleIdentifier() ?? "")
        }
    }
    
    private func formatTime(_ interval: TimeInterval) -> String {
        let hours = Int(interval) / 3600
        let minutes = Int(interval) % 3600 / 60
        let seconds = Int(interval) % 60
        if hours > 0 {
            return String(format: "%dh %dm %ds", hours, minutes, seconds)
        } else if minutes > 0 {
            return String(format: "%dm %ds", minutes, seconds)
        } else {
            return String(format: "%ds", seconds)
        }
    }
}
