import SwiftUI

struct GolferCardView: View {
    let golfer: GolferProfile

    var body: some View {
        VStack(spacing: 0) {
            // Photo area
            ZStack(alignment: .bottomLeading) {
                // Placeholder photo background
                LinearGradient(
                    colors: [.gmGreen.opacity(0.3), .gmDarkGreen.opacity(0.6)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .frame(height: 380)

                Image(systemName: golfer.profileImageName)
                    .font(.system(size: 120))
                    .foregroundColor(.white.opacity(0.5))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                // Name and age overlay
                VStack(alignment: .leading, spacing: 4) {
                    HStack(alignment: .firstTextBaseline, spacing: 8) {
                        Text(golfer.name)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("\(golfer.age)")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.8))
                    }

                    HandicapBadge(handicap: golfer.handicap)
                }
                .padding(20)
            }
            .frame(height: 380)

            // Info area
            VStack(alignment: .leading, spacing: 12) {
                // Course info
                CourseInfoBadge(
                    courseName: golfer.homeCourseName,
                    city: golfer.homeCourseCity,
                    state: golfer.homeCourseState,
                    courseType: golfer.courseType
                )

                // Bio
                Text(golfer.bio)
                    .font(.subheadline)
                    .foregroundColor(.gmTextSecondary)
                    .lineLimit(3)
                    .padding(.horizontal, 4)

                // Member since
                HStack(spacing: 4) {
                    Image(systemName: "calendar")
                        .font(.caption2)
                    Text("Member since \(String(golfer.memberSince))")
                        .font(.caption)
                }
                .foregroundColor(.gmTextSecondary)
                .padding(.horizontal, 4)
            }
            .padding(16)

            Spacer(minLength: 0)
        }
        .background(Color.gmCardBackground)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.15), radius: 10, y: 5)
    }
}

#Preview {
    GolferCardView(golfer: MockData.golfers[0])
        .padding(20)
        .background(Color.gray.opacity(0.1))
}
