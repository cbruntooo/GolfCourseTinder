import SwiftUI

class ProfileViewModel: ObservableObject {
    @Published var user: GolferProfile

    init(user: GolferProfile = MockData.currentUser) {
        self.user = user
    }

    func updateBio(_ bio: String) {
        user.bio = bio
    }

    func updateHandicap(_ handicap: Double) {
        user.handicap = handicap
    }
}
