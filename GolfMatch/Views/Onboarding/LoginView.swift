import SwiftUI

struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            // Header
            VStack(spacing: 8) {
                Image(systemName: "figure.golf")
                    .font(.system(size: 40))
                    .foregroundColor(.gmGreen)

                Text("Welcome Back")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.gmTextPrimary)

                Text("Sign in to find your next round")
                    .font(.subheadline)
                    .foregroundColor(.gmTextSecondary)
            }

            Spacer()

            // Form
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Email")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.gmTextSecondary)

                    TextField("your@email.com", text: $email)
                        .textFieldStyle(.plain)
                        .padding(14)
                        .background(Color.gmLightGreen.opacity(0.5))
                        .cornerRadius(10)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Password")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.gmTextSecondary)

                    SecureField("Password", text: $password)
                        .textFieldStyle(.plain)
                        .padding(14)
                        .background(Color.gmLightGreen.opacity(0.5))
                        .cornerRadius(10)
                }

                HStack {
                    Spacer()
                    Button("Forgot Password?") {}
                        .font(.caption)
                        .foregroundColor(.gmGreen)
                }
            }
            .padding(.horizontal, 24)

            Spacer()

            // Login button
            Button {
                appState.isLoggedIn = true
            } label: {
                Text("Sign In")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.gmGreen)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
        .background(Color.white)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        LoginView()
            .environmentObject(AppState())
    }
}
