import SwiftUI

struct EditProfileView: View {
    @ObservedObject var viewModel: ProfileViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var bio: String = ""
    @State private var handicapString: String = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Photo section
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [.gmGreen, .gmDarkGreen],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 100, height: 100)

                            Image(systemName: viewModel.user.profileImageName)
                                .font(.system(size: 44))
                                .foregroundColor(.white.opacity(0.8))
                        }

                        Button("Change Photo") {}
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.gmGreen)
                    }
                    .padding(.top, 20)

                    // Edit fields
                    VStack(spacing: 16) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Bio")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.gmTextSecondary)

                            TextEditor(text: $bio)
                                .frame(minHeight: 80)
                                .padding(8)
                                .background(Color.gmLightGreen.opacity(0.5))
                                .cornerRadius(10)
                                .scrollContentBackground(.hidden)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Handicap")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.gmTextSecondary)

                            TextField("e.g. 14.2", text: $handicapString)
                                .textFieldStyle(.plain)
                                .padding(14)
                                .background(Color.gmLightGreen.opacity(0.5))
                                .cornerRadius(10)
                                .keyboardType(.decimalPad)
                        }

                        // Course info (read-only for now)
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Home Course")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.gmTextSecondary)

                            CourseInfoBadge(
                                courseName: viewModel.user.homeCourseName,
                                city: viewModel.user.homeCourseCity,
                                state: viewModel.user.homeCourseState,
                                courseType: viewModel.user.courseType
                            )

                            Text("Contact support to change your home course")
                                .font(.caption2)
                                .foregroundColor(.gmTextSecondary)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .background(Color.white)
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(.gmTextSecondary)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.updateBio(bio)
                        if let handicap = Double(handicapString) {
                            viewModel.updateHandicap(handicap)
                        }
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .foregroundColor(.gmGreen)
                }
            }
            .onAppear {
                bio = viewModel.user.bio
                handicapString = String(format: "%.1f", viewModel.user.handicap)
            }
        }
    }
}

#Preview {
    EditProfileView(viewModel: ProfileViewModel())
}
