//
//  HasoLockApp.swift
//  HasoLock
//
//  Created by HCat on 2026/12/9.
//

import SwiftUI

@main
struct HasoLockApp: App {
    
    @StateObject private var appCoordinator = AppCoordinator()
        
    var body: some Scene {
        WindowGroup {
            appCoordinator.rootView
                .environmentObject(appCoordinator)
        }
    }
}
