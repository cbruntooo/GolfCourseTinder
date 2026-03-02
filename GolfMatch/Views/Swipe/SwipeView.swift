import SwiftUI

struct SwipeView: View {
    @StateObject private var viewModel = SwipeViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color.white.ignoresSafeArea()

                if viewModel.golfers.isEmpty {
                    // Empty state
                    VStack(spacing: 16) {
                        Image(systemName: "figure.golf")
                            .font(.system(size: 60))
                            .foregroundColor(.gmGreen.opacity(0.4))

                        Text("No More Golfers")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.gmTextPrimary)

                        Text("Check back later for new golfers in your area")
                            .font(.subheadline)
                            .foregroundColor(.gmTextSecondary)
                            .multilineTextAlignment(.center)

                        Button("Refresh") {
                            viewModel.golfers = MockData.golfers
                        }
                        .font(.headline)
                        .foregroundColor(.gmGreen)
                        .padding(.top, 8)
                    }
                    .padding(40)
                } else {
                    // Card stack
                    ZStack {
                        ForEach(Array(viewModel.golfers.prefix(3).enumerated().reversed()), id: \.element.id) { index, golfer in
                            if index == 0 {
                                SwipeableCard(golfer: golfer, viewModel: viewModel)
                            } else {
                                GolferCardView(golfer: golfer)
                                    .scaleEffect(1.0 - CGFloat(index) * 0.03)
                                    .offset(y: CGFloat(index) * 8)
                                    .allowsHitTesting(false)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 4)
                    .padding(.bottom, 80)

                    // Action buttons
                    VStack {
                        Spacer()
                        ActionButtons(viewModel: viewModel)
                            .padding(.bottom, 16)
                    }
                }

                // Match popup
                if viewModel.showMatchPopup, let matchedGolfer = viewModel.matchedGolfer {
                    MatchPopupView(golfer: matchedGolfer) {
                        viewModel.dismissMatchPopup()
                    }
                    .transition(.opacity.combined(with: .scale))
                    .zIndex(100)
                }
            }
            .animation(.spring(response: 0.4), value: viewModel.showMatchPopup)
            .navigationTitle("GolfMatch")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 6) {
                        Image(systemName: "figure.golf")
                            .foregroundColor(.gmGreen)
                        Text("GolfMatch")
                            .font(.headline)
                            .foregroundColor(.gmDarkGreen)
                    }
                }
            }
        }
    }
}

// MARK: - Swipeable Card

struct SwipeableCard: View {
    let golfer: GolferProfile
    @ObservedObject var viewModel: SwipeViewModel

    @State private var offset: CGSize = .zero
    @State private var rotation: Double = 0

    private var swipeProgress: CGFloat {
        offset.width / 150
    }

    var body: some View {
        ZStack {
            GolferCardView(golfer: golfer)

            // Like overlay
            if swipeProgress > 0 {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.gmGreen.opacity(Double(min(swipeProgress, 1)) * 0.3))
                    .overlay(
                        Text("PLAY")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.gmGreen)
                            .rotationEffect(.degrees(-20))
                            .opacity(Double(min(swipeProgress, 1)))
                            .padding(.top, 40)
                        , alignment: .topLeading
                    )
                    .padding(.leading, 20)
            }

            // Dislike overlay
            if swipeProgress < 0 {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.gmRed.opacity(Double(min(-swipeProgress, 1)) * 0.3))
                    .overlay(
                        Text("PASS")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.gmRed)
                            .rotationEffect(.degrees(20))
                            .opacity(Double(min(-swipeProgress, 1)))
                            .padding(.top, 40)
                        , alignment: .topTrailing
                    )
                    .padding(.trailing, 20)
            }
        }
        .offset(x: offset.width, y: offset.height * 0.3)
        .rotationEffect(.degrees(rotation))
        .gesture(
            DragGesture()
                .onChanged { value in
                    offset = value.translation
                    rotation = Double(value.translation.width / 20)
                }
                .onEnded { value in
                    if value.translation.width > 120 {
                        withAnimation(.easeOut(duration: 0.3)) {
                            offset = CGSize(width: 500, height: 0)
                            rotation = 15
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            viewModel.swipeRight(on: golfer)
                            offset = .zero
                            rotation = 0
                        }
                    } else if value.translation.width < -120 {
                        withAnimation(.easeOut(duration: 0.3)) {
                            offset = CGSize(width: -500, height: 0)
                            rotation = -15
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            viewModel.swipeLeft(on: golfer)
                            offset = .zero
                            rotation = 0
                        }
                    } else {
                        withAnimation(.spring(response: 0.3)) {
                            offset = .zero
                            rotation = 0
                        }
                    }
                }
        )
    }
}

// MARK: - Action Buttons

struct ActionButtons: View {
    @ObservedObject var viewModel: SwipeViewModel

    var body: some View {
        HStack(spacing: 24) {
            // Pass button
            Button {
                if let golfer = viewModel.golfers.first {
                    viewModel.swipeLeft(on: golfer)
                }
            } label: {
                Image(systemName: "xmark")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.gmRed)
                    .frame(width: 60, height: 60)
                    .background(Color.white)
                    .clipShape(Circle())
                    .shadow(color: .gmRed.opacity(0.3), radius: 8, y: 3)
            }

            // Play button
            Button {
                if let golfer = viewModel.golfers.first {
                    viewModel.swipeRight(on: golfer)
                }
            } label: {
                Image(systemName: "checkmark")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.gmGreen)
                    .frame(width: 60, height: 60)
                    .background(Color.white)
                    .clipShape(Circle())
                    .shadow(color: .gmGreen.opacity(0.3), radius: 8, y: 3)
            }
        }
    }
}

// MARK: - Match Popup

struct MatchPopupView: View {
    let golfer: GolferProfile
    let onDismiss: () -> Void

    @State private var animate = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()
                .onTapGesture { onDismiss() }

            VStack(spacing: 24) {
                Text("It's a Match!")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.white)
                    .scaleEffect(animate ? 1 : 0.5)

                Text("You and \(golfer.name) both want to play!")
                    .font(.title3)
                    .foregroundColor(.white.opacity(0.9))

                // Course exchange visual
                HStack(spacing: 20) {
                    VStack(spacing: 8) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.gmGreen)
                        Text("You")
                            .font(.caption)
                            .foregroundColor(.white)
                        Text(MockData.currentUser.homeCourseName)
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.7))
                            .multilineTextAlignment(.center)
                    }

                    Image(systemName: "arrow.left.arrow.right")
                        .font(.title2)
                        .foregroundColor(.gmGold)
                        .scaleEffect(animate ? 1.2 : 0.8)

                    VStack(spacing: 8) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.gmGreen)
                        Text(golfer.name)
                            .font(.caption)
                            .foregroundColor(.white)
                        Text(golfer.homeCourseName)
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.7))
                            .multilineTextAlignment(.center)
                    }
                }
                .padding(.vertical, 16)

                Button {
                    onDismiss()
                } label: {
                    Text("Send a Message")
                        .font(.headline)
                        .foregroundColor(.gmDarkGreen)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.white)
                        .cornerRadius(14)
                }
                .padding(.horizontal, 40)

                Button("Keep Swiping") {
                    onDismiss()
                }
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.8))
            }
            .padding(32)
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                animate = true
            }
        }
    }
}

#Preview {
    SwipeView()
        .environmentObject(AppState())
}
