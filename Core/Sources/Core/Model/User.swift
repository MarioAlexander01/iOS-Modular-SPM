//
//  File.swift
//  Core
//
//  Created by mario alexander on 12/02/26.
//

import Foundation

public struct User: Identifiable, Codable, Sendable {
    public let id: String
    public let name: String

    public init(id: String, name: String) {
        self.id = id
        self.name = name
    }
}
