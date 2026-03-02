import SwiftUI

struct HandicapBadge: View {
    let handicap: Double

    var skillLevel: String {
        switch handicap {
        case ..<5: return "Scratch"
        case 5..<10: return "Low"
        case 10..<18: return "Mid"
        case 18..<25: return "High"
        default: return "Beginner"
        }
    }

    var badgeColor: Color {
        switch handicap {
        case ..<5: return .gmGold
        case 5..<10: return .gmGreen
        case 10..<18: return .blue
        default: return .gmTextSecondary
        }
    }

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "trophy.fill")
                .font(.caption2)
            Text(String(format: "%.1f", handicap))
                .font(.subheadline)
                .fontWeight(.bold)
            Text("HCP")
                .font(.caption2)
                .fontWeight(.medium)
        }
        .foregroundColor(.white)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(badgeColor)
        .cornerRadius(20)
    }
}

#Preview {
    VStack(spacing: 10) {
        HandicapBadge(handicap: 2.1)
        HandicapBadge(handicap: 8.5)
        HandicapBadge(handicap: 14.2)
        HandicapBadge(handicap: 22.0)
    }
    .padding()
}
