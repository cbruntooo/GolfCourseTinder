import SwiftUI

struct MatchDetailView: View {
    let match: Match

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Profile header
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

                        Image(systemName: match.golfer.profileImageName)
                            .font(.system(size: 44))
                            .foregroundColor(.white.opacity(0.8))
                    }

                    Text(match.golfer.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.gmTextPrimary)

                    HandicapBadge(handicap: match.golfer.handicap)
                }
                .padding(.top, 20)

                // Course info
                VStack(alignment: .leading, spacing: 12) {
                    Text("Home Course")
                        .font(.headline)
                        .foregroundColor(.gmTextPrimary)

                    CourseInfoBadge(
                        courseName: match.golfer.homeCourseName,
                        city: match.golfer.homeCourseCity,
                        state: match.golfer.homeCourseState,
                        courseType: match.golfer.courseType
                    )
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

                // Bio
                VStack(alignment: .leading, spacing: 8) {
                    Text("About")
                        .font(.headline)
                        .foregroundColor(.gmTextPrimary)

                    Text(match.golfer.bio)
                        .font(.subheadline)
                        .foregroundColor(.gmTextSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

                // Details
                VStack(alignment: .leading, spacing: 12) {
                    Text("Details")
                        .font(.headline)
                        .foregroundColor(.gmTextPrimary)

                    DetailRow(label: "Age", value: "\(match.golfer.age)")
                    DetailRow(label: "Handicap", value: String(format: "%.1f", match.golfer.handicap))
                    DetailRow(label: "Course Type", value: match.golfer.courseType.rawValue)
                    DetailRow(label: "Member Since", value: String(match.golfer.memberSince))
                    DetailRow(label: "Matched", value: match.matchDate.formatted(date: .abbreviated, time: .omitted))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

                // Action buttons
                VStack(spacing: 12) {
                    Button {} label: {
                        Label("Send Message", systemImage: "message.fill")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.gmGreen)
                            .cornerRadius(14)
                    }

                    Button {} label: {
                        Label("Propose Tee Time", systemImage: "calendar.badge.plus")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.gmGreen)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.gmLightGreen)
                            .cornerRadius(14)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
        }
        .background(Color.white)
        .navigationTitle(match.golfer.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DetailRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundColor(.gmTextSecondary)
            Spacer()
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.gmTextPrimary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        MatchDetailView(match: MockData.sampleMatches[0])
    }
}
