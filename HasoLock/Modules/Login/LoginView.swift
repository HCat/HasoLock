//
//  LoginView.swift
//  HasoLock
//
//  Created by HCat on 2026/12/15.
//

import SwiftUI

/*

View 被创建（struct 初始化）
    ↓
body 第一次计算（渲染到屏幕上）
    ↓
onAppear 执行 ✅
    ↓
（用户看到 View 了）
    ↓
（状态变化 → body 重新计算 → 重新渲染）
    ↓
（View 从屏幕上移除）
    ↓
onDisappear 执行 ✅
    ↓
View 被销毁

*/


struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    
    init() {
        print("1️⃣ init - View 被创建（struct 初始化）")
    }
    
    var body: some View {
            VStack(spacing: 24) {
                Text("登录页面")
                    .font(.title)
                
                Button("模拟登录（点我）") {
                    viewModel.mockLogin()
                }
                .buttonStyle(.borderedProminent)
            }
            .onAppear {
                print("✅ LoginView 出现了")
            }
        }
}
