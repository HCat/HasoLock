//
//  AppCoordinator.swift
//  HasoLock
//
//  Created by HCat on 2026/12/10.
//
import Combine
import SwiftUI

@MainActor
final class AppCoordinator: ObservableObject {
    
    private let session = UserSessionManager.shared
    
    private let loginCoordinator = LoginCoordinator()
    
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        session.$userInfo
            .map { $0?.isLoginIn ?? false }   // 提取子属性
            .removeDuplicates()               // 只在值真正改变时触发（避免重复）
            .sink { [weak self] _ in
                
                self?.objectWillChange.send()
            }
            .store(in: &cancellables)
    }
    

    @ViewBuilder
    var rootView: some View {
        if let user = session.userInfo, user.isLoginIn {
            Text("首页（待开发）")
        }else {
            loginCoordinator.start()
            
        }
    }
    
    
}
