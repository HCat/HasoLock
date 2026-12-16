//
//  LoginCoordinator.swift
//  HasoLock
//
//  Created by HCat on 2026/12/15.
//

import Combine
import SwiftUI



@MainActor
struct LoginCoordinator {
    
    @ViewBuilder
    func start() -> some View {
        LoginView()
    }
}
