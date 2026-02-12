//
//  File.swift
//  Core
//
//  Created by mario alexander on 12/02/26.
//

import Foundation
import Combine

public final class SessionStore: ObservableObject {

    @MainActor public static let shared = SessionStore()

    @Published public var user: User?

    private init() {}

    public func login(user: User) {
        self.user = user
    }

    public func logout() {
        user = nil
    }
}

