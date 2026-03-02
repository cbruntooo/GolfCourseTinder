import SwiftUI

struct WelcomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var showLogin = false
    @State private var showSignUp = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Spacer()

                // Logo area
                VStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(Color.gmLightGreen)
                            .frame(width: 120, height: 120)

                        Image(systemName: "figure.golf")
                            .font(.system(size: 50))
                            .foregroundColor(.gmGreen)
                    }

                    Text("GolfMatch")
                        .font(.system(size: 38, weight: .bold))
                        .foregroundColor(.gmDarkGreen)

                    Text("Match. Play. Repeat.")
                        .font(.title3)
                        .foregroundColor(.gmTextSecondary)
                }

                Spacer()

                // Description
                VStack(spacing: 12) {
                    FeatureRow(icon: "arrow.left.arrow.right", text: "Swap rounds at each other's courses")
                    FeatureRow(icon: "person.2.fill", text: "Meet golfers who want to play new courses")
                    FeatureRow(icon: "mappin.and.ellipse", text: "Discover courses across the country")
                }
                .padding(.horizontal, 32)

                Spacer()

                // Buttons
                VStack(spacing: 12) {
                    Button {
                        showSignUp = true
                    } label: {
                        Text("Get Started")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.gmGreen)
                            .cornerRadius(14)
                    }

                    Button {
                        showLogin = true
                    } label: {
                        Text("I already have an account")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.gmGreen)
                    }
                    .padding(.bottom, 8)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
            }
            .background(Color.white)
            .navigationDestination(isPresented: $showLogin) {
                LoginView()
            }
            .navigationDestination(isPresented: $showSignUp) {
                SignUpView()
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.gmGreen)
                .frame(width: 32)

            Text(text)
                .font(.subheadline)
                .foregroundColor(.gmTextPrimary)

            Spacer()
        }
    }
}

#Preview {
    WelcomeView()
        .environmentObject(AppState())
}
