//
//  LoginError.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//
import Foundation

enum LoginError: Error {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var message: String {
        switch self {
        case .emptyUsername: return "Please enter your username."
        case .emptyPassword: return "Please enter your password."
        case .invalidCredentials: return "Invalid username or password."
        }
    }
}

protocol LoginValidatorProtocol {
    func validate(username: String, password: String) -> LoginError?
}

struct LoginValidator: LoginValidatorProtocol {
    func validate(username: String, password: String) -> LoginError? {
        if username.isEmpty { return .emptyUsername }
        if password.isEmpty { return .emptyPassword }
        if username != "testuser" || password != "Password123" {
            return .invalidCredentials
        }
        return nil   // nil मतलब सब सही
    }
}
