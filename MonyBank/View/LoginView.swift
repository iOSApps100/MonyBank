//
//  LoginView.swift
//  MonyBank
//
//  Created by Vikram Kumar on 31/12/26.
//

// Views/LoginView.swift
import SwiftUI

struct LoginView: View {
    @ObservedObject var viewModel: LoginViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("Retail Bank").font(.largeTitle)

            TextField("Username", text: $viewModel.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            SecureField("Password", text: $viewModel.password)

            if let message = viewModel.errorMessage {
                Text(message).foregroundStyle(.red)
            }

            Button("Login") { viewModel.login() }
                .buttonStyle(.borderedProminent)
        }
        .textFieldStyle(.roundedBorder)
        .padding()
    }
}
