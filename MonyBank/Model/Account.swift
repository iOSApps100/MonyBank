//
//  Account.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//

// Models/Account.swift
import Foundation

struct Account: Identifiable {
    let id = UUID()
    let type: String
    let lastFourDigits: String
    let balance: Decimal

    static let samples = [
        Account(type: "Current Account", lastFourDigits: "1234", balance: 5250),
        Account(type: "Savings Account", lastFourDigits: "5678", balance: 12750),
        Account(type: "Credit Card", lastFourDigits: "9012", balance: 1200)
    ]
}
