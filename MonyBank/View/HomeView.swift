//
//  HomeView.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//


import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Home")
        }
        .task { await viewModel.load() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Loading...")

        case .failed(let message):
            VStack(spacing: 12) {
                Text(message)
                Button("Retry") {
                    Task { await viewModel.load() }
                }
            }

        case .loaded(let customer):
            List {
                Section("Welcome") {
                    Text(customer.name)
                    Text(customer.username)
                    Text(customer.email)
                }
                Section("Accounts") {
                    ForEach(Account.samples) { account in
                        VStack(alignment: .leading) {
                            Text(account.type)
                            Text("**** \(account.lastFourDigits)")
                            Text(account.balance, format: .currency(code: "GBP"))
                        }
                    }
                }
            }
        }
    }
}
