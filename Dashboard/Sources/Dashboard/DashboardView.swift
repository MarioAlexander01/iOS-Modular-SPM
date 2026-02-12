//
//  File.swift
//  Dashboard
//
//  Created by mario alexander on 12/02/26.
//

import SwiftUI
import Core

public struct DashboardView: View {

    @ObservedObject var session = SessionStore.shared

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            Text("Dashboard")
                .font(.largeTitle)

            Text("Welcome \(session.user?.name ?? "")")

            Button("Logout") {
                session.logout()
            }
        }
    }
}

