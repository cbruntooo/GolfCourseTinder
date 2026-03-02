import SwiftUI

struct ChatView: View {
    let match: Match
    @ObservedObject var viewModel: MatchesViewModel
    @State private var messageText = ""

    var body: some View {
        VStack(spacing: 0) {
            // Course exchange banner
            HStack(spacing: 8) {
                Image(systemName: "arrow.left.arrow.right")
                    .font(.caption)
                    .foregroundColor(.gmGreen)

                Text("Course swap: \(MockData.currentUser.homeCourseName)")
                    .font(.caption)
                    .foregroundColor(.gmTextSecondary)

                Image(systemName: "arrow.right")
                    .font(.caption2)
                    .foregroundColor(.gmTextSecondary)

                Text(match.golfer.homeCourseName)
                    .font(.caption)
                    .foregroundColor(.gmTextSecondary)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity)
            .background(Color.gmLightGreen)

            // Messages
            ScrollView {
                ScrollViewReader { proxy in
                    LazyVStack(spacing: 8) {
                        ForEach(match.messages) { message in
                            MessageBubble(message: message)
                                .id(message.id)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .onChange(of: match.messages.count) {
                        if let lastMessage = match.messages.last {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }

            // Input bar
            HStack(spacing: 12) {
                TextField("Type a message...", text: $messageText)
                    .padding(12)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(20)

                Button {
                    guard !messageText.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                    viewModel.sendMessage(messageText, to: match)
                    messageText = ""
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title)
                        .foregroundColor(messageText.isEmpty ? .gmTextSecondary : .gmGreen)
                }
                .disabled(messageText.isEmpty)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.white)
            .shadow(color: .black.opacity(0.05), radius: 4, y: -2)
        }
        .background(Color.white)
        .navigationTitle(match.golfer.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Message Bubble

struct MessageBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.isFromCurrentUser { Spacer(minLength: 60) }

            VStack(alignment: message.isFromCurrentUser ? .trailing : .leading, spacing: 4) {
                Text(message.text)
                    .font(.subheadline)
                    .foregroundColor(message.isFromCurrentUser ? .white : .gmTextPrimary)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(
                        message.isFromCurrentUser
                            ? Color.gmGreen
                            : Color.gray.opacity(0.12)
                    )
                    .cornerRadius(18)

                Text(message.timestamp.formatted(date: .omitted, time: .shortened))
                    .font(.caption2)
                    .foregroundColor(.gmTextSecondary)
                    .padding(.horizontal, 4)
            }

            if !message.isFromCurrentUser { Spacer(minLength: 60) }
        }
    }
}

#Preview {
    NavigationStack {
        ChatView(
            match: MockData.sampleMatches[0],
            viewModel: MatchesViewModel()
        )
    }
}
