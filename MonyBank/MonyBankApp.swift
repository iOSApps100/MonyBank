//
//  MonyBankApp.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//

import SwiftUI

@main
struct MonyBankApp: App {
    @StateObject private var loginViewModel =
            LoginViewModel(validator: LoginValidator())
    @StateObject private var homeViewModel = HomeViewModel(service: CustomerService())
    var body: some Scene {
        WindowGroup {
            if loginViewModel.isLoggedIn {
                HomeView(viewModel: homeViewModel)
            } else {
                LoginView(viewModel: loginViewModel)
            }
          
        }
    }
}
