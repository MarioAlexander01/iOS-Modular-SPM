//
//  File.swift
//  Core
//
//  Created by mario alexander on 12/02/26.
//

import Alamofire

public final class APIClient {

    @MainActor public static let shared = APIClient()

    private init() {}

    public func fetchUsers() async throws -> [User] {
        try await AF.request("https://jsonplaceholder.typicode.com/users")
            .serializingDecodable([User].self)
            .value
    }
}



