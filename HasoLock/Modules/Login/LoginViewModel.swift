//
//  LoginViewModel.swift
//  HasoLock
//
//  Created by HCat on 2026/12/15.
//

import Foundation
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    
    func mockLogin() {
        let fakeUser = UserInfo(
            id : "",
            telephone : "",
            userName : "",
            username : "",
            sex : "",
            orgId : "",
            orgName : "",
            isLoginIn : false,
        )
            
        UserSessionManager.shared.loginIn(fakeUser)
            
    }
}
