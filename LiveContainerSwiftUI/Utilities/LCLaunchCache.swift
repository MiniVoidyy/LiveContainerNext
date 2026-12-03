//
//  LCLaunchCache.swift
//  LiveContainerSwiftUI
//
//  Pre-warmed launch cache for way faster app opening.
//  Caches resolved container URLs, bundle paths, and signing state.
//

import Foundation

/// Singleton cache that pre-warms app launch data to minimize first-launch latency.
final class LCLaunchCache {
    static let shared = LCLaunchCache()
    
    private let queue = DispatchQueue(label: "com.kdt.livecontainernext.launchcache", qos: .userInitiated)
    
    // Cache of resolved container URLs by (bundleId, containerFolderName)
    private var containerURLCache: [String: URL] = [:]
    
    // Cache of bundle paths by bundleId
    private var bundlePathCache: [String: String] = [:]
    
    // Cache of whether an app is signed (timestamp-based)
    private var signStateCache: [String: Date] = [:]
    
    // Pre-warmed app list: bundleIds that should be ready to launch instantly
    private var prewarmedBundleIds: Set<String> = []
    
    private init() {}
    
    // MARK: - Container URL Cache
    
    func containerURL(forKey key: String) -> URL? {
        queue.sync { containerURLCache[key] }
    }
    
    func setContainerURL(_ url: URL, forKey key: String) {
        queue.async { [weak self] in
            self?.containerURLCache[key] = url
        }
    }
    
    func removeContainerURL(forKey key: String) {
        queue.async { [weak self] in
            self?.containerURLCache.removeValue(forKey: key)
        }
    }
    
    // MARK: - Bundle Path Cache
    
    func bundlePath(for bundleId: String) -> String? {
        queue.sync { bundlePathCache[bundleId] }
    }
    
    func setBundlePath(_ path: String, for bundleId: String) {
        queue.async { [weak self] in
            self?.bundlePathCache[bundleId] = path
        }
    }
    
    // MARK: - Sign State Cache
    
    func signDate(for bundleId: String) -> Date? {
        queue.sync { signStateCache[bundleId] }
    }
    
    func setSignDate(_ date: Date, for bundleId: String) {
        queue.async { [weak self] in
            self?.signStateCache[bundleId] = date
        }
    }
    
    func isRecentlySigned(_ bundleId: String, withinHours: Int = 24) -> Bool {
        guard let signDate = signDate(for: bundleId) else { return false }
        let hours = Date().timeIntervalSince(signDate) / 3600
        return hours < Double(withinHours)
    }
    
    // MARK: - Pre-warming
    
    func isPrewarmed(_ bundleId: String) -> Bool {
        queue.sync { prewarmedBundleIds.contains(bundleId) }
    }
    
    func prewarm(_ bundleId: String) {
        queue.async { [weak self] in
            self?.prewarmedBundleIds.insert(bundleId)
        }
    }
    
    func unPrewarm(_ bundleId: String) {
        queue.async { [weak self] in
            self?.prewarmedBundleIds.remove(bundleId)
        }
    }
    
    func prewarmedApps() -> [String] {
        queue.sync { Array(prewarmedBundleIds) }
    }
    
    // MARK: - Batch Pre-warm
    
    /// Pre-warm launch data for a list of apps (call after install/refresh).
    func prewarmApps(_ bundleIds: [String]) {
        for bundleId in bundleIds {
            prewarm(bundleId)
        }
    }
    
    // MARK: - Clear
    
    func clear() {
        queue.async { [weak self] in
            self?.containerURLCache.removeAll()
            self?.bundlePathCache.removeAll()
            self?.signStateCache.removeAll()
            self?.prewarmedBundleIds.removeAll()
        }
    }
}
