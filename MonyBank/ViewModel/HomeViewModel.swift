//
//  HomeViewModel.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//

import Foundation
import Combine

enum HomeState {
    case loading
    case loaded(Customer)
    case failed(String)
}

@MainActor
final class HomeViewModel: ObservableObject {
    @Published private(set) var state = HomeState.loading

    private let service: CustomerServiceProtocol

    init(service: CustomerServiceProtocol) {
        self.service = service
    }

    func load() async {
        // Data पहले से है, तो दोबारा API call नहीं
        if case .loaded = state { return }

        state = .loading
        do {
            let customer = try await service.fetchCustomer()
            state = .loaded(customer)
        } catch {
            state = .failed("Could not load your details. Please try again.")
        }
    }
}
