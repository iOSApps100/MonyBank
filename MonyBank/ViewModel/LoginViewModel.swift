//
//  LoginViewModel.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//

import Foundation
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published private(set) var errorMessage: String?
    @Published private(set) var isLoggedIn = false

    private let validator: LoginValidatorProtocol

    init(validator: LoginValidatorProtocol) {
        self.validator = validator
    }

    func login() {
        if let error = validator.validate(username: username, password: password) {
            errorMessage = error.message
            return
        }
        errorMessage = nil
        password = ""   
        isLoggedIn = true
    }
}
