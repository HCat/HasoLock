//
//  UserSessionManager.swift
//  HasoLock
//
//  Created by HCat on 2026/12/14.
//

import Foundation
import Combine

@MainActor
final class UserSessionManager: ObservableObject {
    
    static let shared = UserSessionManager();
    
    @Published var userInfo : UserInfo?
    
    private init() {
        loadFromLocal()
    }
    
    private func saveToLocal(_ user: UserInfo) {
        if let data = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(data, forKey: UserDefaultsKeys.userInfo)
        }
    }
    
    
    private func loadFromLocal() {
        
        guard let data = UserDefaults.standard.data(forKey: UserDefaultsKeys.userInfo) else { return }
        guard let user = try? JSONDecoder().decode(UserInfo.self, from: data) else { return }
        
        self.userInfo = user
        
    }
    
    func loginIn(_ user: UserInfo) {
        self.userInfo = user
        saveToLocal(user)
        
        updateUser{ user in
            user.isLoginIn = true
            
        }
        
        
    }
    
    
    func loginOut() {
        
        self.userInfo = nil
        UserDefaults.standard.removeObject(forKey: UserDefaultsKeys.userInfo)
        
        
    }
    
    
    func switchOrg(orgId: String, orgName: String) {
        guard var user = userInfo else {
            return
        }
        user.orgId = orgId
        user.orgName = orgName
        self.userInfo = user
        saveToLocal(user)
        
    }
    
    
    func updateUser(_ update: (inout UserInfo) -> Void) {
        guard var user = userInfo else {
            return
        }
        update(&user)
        self.userInfo = user
        saveToLocal(user)
        
    }
    
    
    
    
    
    
}

