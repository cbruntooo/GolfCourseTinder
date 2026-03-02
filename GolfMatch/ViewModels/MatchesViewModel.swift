import SwiftUI

class MatchesViewModel: ObservableObject {
    @Published var matches: [Match] = MockData.sampleMatches

    var newMatches: [Match] {
        matches.filter { $0.isNew }
    }

    var conversations: [Match] {
        matches.filter { !$0.isNew && $0.lastMessage != nil }
    }

    func sendMessage(_ text: String, to match: Match) {
        guard let index = matches.firstIndex(where: { $0.id == match.id }) else { return }
        let message = ChatMessage(text: text, isFromCurrentUser: true)
        matches[index].messages.append(message)
        matches[index].lastMessage = text
    }
}
