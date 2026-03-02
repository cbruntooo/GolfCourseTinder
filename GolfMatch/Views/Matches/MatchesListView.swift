import SwiftUI

struct MatchesListView: View {
    @StateObject private var viewModel = MatchesViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // New matches section
                    if !viewModel.newMatches.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("New Matches")
                                .font(.headline)
                                .foregroundColor(.gmTextPrimary)
                                .padding(.horizontal)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(viewModel.newMatches) { match in
                                        NavigationLink {
                                            MatchDetailView(match: match)
                                        } label: {
                                            NewMatchCell(golfer: match.golfer)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }

                    // Conversations section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Messages")
                            .font(.headline)
                            .foregroundColor(.gmTextPrimary)
                            .padding(.horizontal)

                        if viewModel.conversations.isEmpty {
                            VStack(spacing: 12) {
                                Image(systemName: "message")
                                    .font(.system(size: 40))
                                    .foregroundColor(.gmTextSecondary.opacity(0.5))

                                Text("No messages yet")
                                    .font(.subheadline)
                                    .foregroundColor(.gmTextSecondary)

                                Text("Match with golfers and start chatting!")
                                    .font(.caption)
                                    .foregroundColor(.gmTextSecondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 40)
                        } else {
                            LazyVStack(spacing: 0) {
                                ForEach(viewModel.conversations) { match in
                                    NavigationLink {
                                        ChatView(match: match, viewModel: viewModel)
                                    } label: {
                                        ConversationCell(match: match)
                                    }
                                    Divider()
                                        .padding(.leading, 76)
                                }
                            }
                        }
                    }
                }
                .padding(.top, 12)
            }
            .background(Color.white)
            .navigationTitle("Matches")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - New Match Cell

struct NewMatchCell: View {
    let golfer: GolferProfile

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.gmGreen, .gmDarkGreen],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 72, height: 72)

                Image(systemName: golfer.profileImageName)
                    .font(.system(size: 32))
                    .foregroundColor(.white.opacity(0.8))

                // New badge
                Circle()
                    .fill(Color.gmGold)
                    .frame(width: 16, height: 16)
                    .overlay(
                        Circle().stroke(Color.white, lineWidth: 2)
                    )
                    .offset(x: 26, y: -26)
            }

            Text(golfer.name)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.gmTextPrimary)
                .lineLimit(1)

            Text(golfer.homeCourseName)
                .font(.caption2)
                .foregroundColor(.gmTextSecondary)
                .lineLimit(1)
        }
        .frame(width: 80)
    }
}

// MARK: - Conversation Cell

struct ConversationCell: View {
    let match: Match

    var body: some View {
        HStack(spacing: 12) {
            // Avatar
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.gmGreen.opacity(0.6), .gmDarkGreen.opacity(0.8)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 56, height: 56)

                Image(systemName: match.golfer.profileImageName)
                    .font(.system(size: 24))
                    .foregroundColor(.white.opacity(0.8))
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(match.golfer.name)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.gmTextPrimary)

                    Spacer()

                    Text(match.matchDate.formatted(.relative(presentation: .named)))
                        .font(.caption2)
                        .foregroundColor(.gmTextSecondary)
                }

                HStack(spacing: 4) {
                    Image(systemName: "flag.fill")
                        .font(.caption2)
                        .foregroundColor(.gmGreen)

                    Text(match.golfer.homeCourseName)
                        .font(.caption)
                        .foregroundColor(.gmGreen)
                }

                if let lastMessage = match.lastMessage {
                    Text(lastMessage)
                        .font(.caption)
                        .foregroundColor(.gmTextSecondary)
                        .lineLimit(1)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
    }
}

#Preview {
    MatchesListView()
}
