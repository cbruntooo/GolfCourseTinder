import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = ProfileViewModel()
    @State private var showEditProfile = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Profile header
                    VStack(spacing: 16) {
                        ZStack(alignment: .bottomTrailing) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [.gmGreen, .gmDarkGreen],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 120, height: 120)

                                Image(systemName: viewModel.user.profileImageName)
                                    .font(.system(size: 52))
                                    .foregroundColor(.white.opacity(0.8))
                            }

                            Button {
                                showEditProfile = true
                            } label: {
                                Image(systemName: "pencil.circle.fill")
                                    .font(.title2)
                                    .foregroundColor(.gmGreen)
                                    .background(Circle().fill(Color.white).padding(2))
                            }
                        }

                        VStack(spacing: 4) {
                            Text(viewModel.user.name)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.gmTextPrimary)

                            Text("\(viewModel.user.age) years old")
                                .font(.subheadline)
                                .foregroundColor(.gmTextSecondary)
                        }

                        HandicapBadge(handicap: viewModel.user.handicap)
                    }
                    .padding(.top, 20)

                    // Home course card
                    VStack(alignment: .leading, spacing: 12) {
                        Text("My Home Course")
                            .font(.headline)
                            .foregroundColor(.gmTextPrimary)

                        CourseInfoBadge(
                            courseName: viewModel.user.homeCourseName,
                            city: viewModel.user.homeCourseCity,
                            state: viewModel.user.homeCourseState,
                            courseType: viewModel.user.courseType
                        )

                        HStack(spacing: 4) {
                            Image(systemName: "calendar")
                                .font(.caption2)
                            Text("Member since \(String(viewModel.user.memberSince))")
                                .font(.caption)
                        }
                        .foregroundColor(.gmTextSecondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                    // Bio
                    VStack(alignment: .leading, spacing: 8) {
                        Text("About Me")
                            .font(.headline)
                            .foregroundColor(.gmTextPrimary)

                        Text(viewModel.user.bio)
                            .font(.subheadline)
                            .foregroundColor(.gmTextSecondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                    // Stats
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Stats")
                            .font(.headline)
                            .foregroundColor(.gmTextPrimary)

                        HStack(spacing: 20) {
                            StatCard(value: "12", label: "Matches", icon: "heart.fill")
                            StatCard(value: "4", label: "Rounds Played", icon: "flag.fill")
                            StatCard(value: "8", label: "Courses", icon: "mappin")
                        }
                    }
                    .padding(.horizontal)

                    // Settings section
                    VStack(spacing: 0) {
                        SettingsRow(icon: "bell.fill", label: "Notifications", color: .gmGreen)
                        Divider().padding(.leading, 48)
                        SettingsRow(icon: "lock.fill", label: "Privacy", color: .gmGreen)
                        Divider().padding(.leading, 48)
                        SettingsRow(icon: "questionmark.circle.fill", label: "Help & Support", color: .gmGreen)
                        Divider().padding(.leading, 48)

                        Button {
                            appState.isLoggedIn = false
                        } label: {
                            SettingsRow(icon: "arrow.right.square.fill", label: "Log Out", color: .gmRed)
                        }
                    }
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                }
            }
            .background(Color.white)
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showEditProfile) {
                EditProfileView(viewModel: viewModel)
            }
        }
    }
}

// MARK: - Stat Card

struct StatCard: View {
    let value: String
    let label: String
    let icon: String

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.gmGreen)

            Text(value)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.gmTextPrimary)

            Text(label)
                .font(.caption2)
                .foregroundColor(.gmTextSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.gmLightGreen.opacity(0.5))
        .cornerRadius(12)
    }
}

// MARK: - Settings Row

struct SettingsRow: View {
    let icon: String
    let label: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.body)
                .foregroundColor(color)
                .frame(width: 28)

            Text(label)
                .font(.subheadline)
                .foregroundColor(label == "Log Out" ? .gmRed : .gmTextPrimary)

            Spacer()

            if label != "Log Out" {
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.gmTextSecondary)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 14)
    }
}

#Preview {
    ProfileView()
        .environmentObject(AppState())
}
