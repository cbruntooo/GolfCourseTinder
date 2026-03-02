import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var appState: AppState
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 8) {
                    Image(systemName: "figure.golf")
                        .font(.system(size: 40))
                        .foregroundColor(.gmGreen)

                    Text("Join GolfMatch")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.gmTextPrimary)

                    Text("Create your account to start matching")
                        .font(.subheadline)
                        .foregroundColor(.gmTextSecondary)
                }
                .padding(.top, 24)

                // Form
                VStack(spacing: 16) {
                    FormField(label: "Full Name", placeholder: "John Smith", text: $name)

                    FormField(label: "Email", placeholder: "your@email.com", text: $email, keyboard: .emailAddress)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Password")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.gmTextSecondary)

                        SecureField("Create a password", text: $password)
                            .textFieldStyle(.plain)
                            .padding(14)
                            .background(Color.gmLightGreen.opacity(0.5))
                            .cornerRadius(10)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Confirm Password")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.gmTextSecondary)

                        SecureField("Confirm your password", text: $confirmPassword)
                            .textFieldStyle(.plain)
                            .padding(14)
                            .background(Color.gmLightGreen.opacity(0.5))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal, 24)

                // Sign up button
                Button {
                    appState.isLoggedIn = true
                } label: {
                    Text("Create Account")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.gmGreen)
                        .cornerRadius(14)
                }
                .padding(.horizontal, 24)

                // Terms
                Text("By creating an account, you agree to our Terms of Service and Privacy Policy")
                    .font(.caption2)
                    .foregroundColor(.gmTextSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .padding(.bottom, 24)
            }
        }
        .background(Color.white)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FormField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.gmTextSecondary)

            TextField(placeholder, text: $text)
                .textFieldStyle(.plain)
                .padding(14)
                .background(Color.gmLightGreen.opacity(0.5))
                .cornerRadius(10)
                .keyboardType(keyboard)
                .textInputAutocapitalization(keyboard == .emailAddress ? .never : .words)
        }
    }
}

#Preview {
    NavigationStack {
        SignUpView()
            .environmentObject(AppState())
    }
}
