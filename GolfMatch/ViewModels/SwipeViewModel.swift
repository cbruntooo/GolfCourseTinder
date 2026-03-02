import SwiftUI

class SwipeViewModel: ObservableObject {
    @Published var golfers: [GolferProfile] = MockData.golfers
    @Published var showMatchPopup = false
    @Published var matchedGolfer: GolferProfile?

    func swipeRight(on golfer: GolferProfile) {
        removeTopCard()
        // Simulate a match ~40% of the time
        if Int.random(in: 0...4) < 2 {
            matchedGolfer = golfer
            showMatchPopup = true
        }
    }

    func swipeLeft(on golfer: GolferProfile) {
        removeTopCard()
    }

    func dismissMatchPopup() {
        showMatchPopup = false
        matchedGolfer = nil
    }

    private func removeTopCard() {
        guard !golfers.isEmpty else { return }
        golfers.removeFirst()
    }
}
