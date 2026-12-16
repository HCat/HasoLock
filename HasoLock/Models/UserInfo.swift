//
//  UserInfo.swift
//  HasoLock
//
//  Created by HCat on 2026/12/15.
//

import Foundation

struct UserInfo: Codable {
   
    let id: String
    let telephone: String
    let userName: String
    let username: String
    let sex: String
    
    // MARK: - 可变字段（切换组织会变化）
    var orgId: String
    var orgName: String
    var isLoginIn: Bool
    
}
