//
//  ModularAppsApp.swift
//  ModularApps
//
//  Created by mario alexander on 12/02/26.
//

import SwiftUI
import Login
import Dashboard
import Core

@main
struct ModularAppsApp: App {
    @StateObject var session = SessionStore.shared
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(session)
        }
    }
}

struct RootView: View {

    @ObservedObject var session = SessionStore.shared

    var body: some View {
        Group {
            if session.user == nil {
                LoginView()
            } else {
                DashboardView()
            }
        }
    }
}
