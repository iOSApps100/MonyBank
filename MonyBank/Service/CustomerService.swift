//
//  CustomerService.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//

import Foundation

protocol CustomerServiceProtocol: Sendable {
    func fetchCustomer() async throws -> Customer
}

struct CustomerService: CustomerServiceProtocol {
    func fetchCustomer() async throws -> Customer {
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        let (data, response) = try await URLSession.shared.data(from: url)

        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let customers = try JSONDecoder().decode([Customer].self, from: data)

        guard let customer = customers.first else {
            throw URLError(.cannotParseResponse)
        }
        return customer
    }
}
