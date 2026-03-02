import Foundation

struct Match: Identifiable {
    let id: UUID
    let golfer: GolferProfile
    let matchDate: Date
    var lastMessage: String?
    var messages: [ChatMessage]
    var isNew: Bool

    init(id: UUID = UUID(), golfer: GolferProfile, matchDate: Date = Date(), lastMessage: String? = nil, messages: [ChatMessage] = [], isNew: Bool = false) {
        self.id = id
        self.golfer = golfer
        self.matchDate = matchDate
        self.lastMessage = lastMessage
        self.messages = messages
        self.isNew = isNew
    }
}

struct ChatMessage: Identifiable {
    let id: UUID
    let text: String
    let isFromCurrentUser: Bool
    let timestamp: Date

    init(id: UUID = UUID(), text: String, isFromCurrentUser: Bool, timestamp: Date = Date()) {
        self.id = id
        self.text = text
        self.isFromCurrentUser = isFromCurrentUser
        self.timestamp = timestamp
    }
}
