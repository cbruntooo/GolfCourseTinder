import SwiftUI

struct CourseInfoBadge: View {
    let courseName: String
    let city: String
    let state: String
    let courseType: GolferProfile.CourseType

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "flag.fill")
                .foregroundColor(.gmGreen)
                .font(.caption)

            VStack(alignment: .leading, spacing: 2) {
                Text(courseName)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.gmTextPrimary)

                HStack(spacing: 4) {
                    Text("\(city), \(state)")
                        .font(.caption)
                        .foregroundColor(.gmTextSecondary)

                    Text("·")
                        .foregroundColor(.gmTextSecondary)

                    Text(courseType.rawValue)
                        .font(.caption2)
                        .fontWeight(.medium)
                        .foregroundColor(.gmGreen)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.gmLightGreen)
                        .cornerRadius(4)
                }
            }
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }
}

#Preview {
    CourseInfoBadge(
        courseName: "Augusta National",
        city: "Augusta",
        state: "GA",
        courseType: .privateClub
    )
    .padding()
}
