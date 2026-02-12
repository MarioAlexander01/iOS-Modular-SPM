//
//  SwiftUIView.swift
//  Login
//
//  Created by mario alexander on 12/02/26.
//

import SwiftUI
import Core

public struct LoginView: View {

    @ObservedObject var session = SessionStore.shared

    public init() {}

    public var body: some View {
        VStack(spacing: 24) {
            Text("Login")
                .font(.largeTitle)

            Button("Sign In") {
                let user = User(id: "1", name: "John")
                session.login(user: user)
            }
        }
    }
}

#Preview {
    LoginView()
}
