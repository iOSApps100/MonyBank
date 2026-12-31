//
//  MonyBankApp.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//

import SwiftUI

@main
struct MonyBankApp: App {
    @StateObject private var homeViewModel = HomeViewModel(service: CustomerService())
    var body: some Scene {
        WindowGroup {
            HomeView(viewModel: homeViewModel)
        }
    }
}
