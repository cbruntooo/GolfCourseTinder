import SwiftUI

struct ProfileSetupView: View {
    @EnvironmentObject var appState: AppState
    @State private var currentStep = 0
    @State private var name = ""
    @State private var age = ""
    @State private var bio = ""
    @State private var handicap = ""
    @State private var selectedCourse = ""
    @State private var courseCity = ""
    @State private var courseState = ""
    @State private var courseType: GolferProfile.CourseType = .privateClub

    let sampleCourses = [
        "Royal Melbourne", "Kingston Heath", "Metropolitan",
        "Victoria Golf Club", "Commonwealth Golf Club",
        "Yarra Yarra", "Huntingdale", "Peninsula Kingswood"
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Progress bar
            HStack(spacing: 4) {
                ForEach(0..<4) { step in
                    Capsule()
                        .fill(step <= currentStep ? Color.gmGreen : Color.gray.opacity(0.2))
                        .frame(height: 4)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 12)

            TabView(selection: $currentStep) {
                // Step 1: Photo & Name
                VStack(spacing: 24) {
                    Spacer()

                    Text("Let's set up your profile")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.gmTextPrimary)

                    // Photo placeholder
                    ZStack {
                        Circle()
                            .fill(Color.gmLightGreen)
                            .frame(width: 120, height: 120)

                        Image(systemName: "camera.fill")
                            .font(.system(size: 36))
                            .foregroundColor(.gmGreen)
                    }

                    Button("Add Photo") {}
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.gmGreen)

                    FormField(label: "Your Name", placeholder: "John Smith", text: $name)
                        .padding(.horizontal, 24)

                    FormField(label: "Age", placeholder: "32", text: $age, keyboard: .numberPad)
                        .padding(.horizontal, 24)

                    Spacer()

                    nextButton(enabled: !name.isEmpty && !age.isEmpty)
                }
                .tag(0)

                // Step 2: Golf Info
                VStack(spacing: 24) {
                    Spacer()

                    Text("Your Golf Details")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.gmTextPrimary)

                    Image(systemName: "trophy.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.gmGold)

                    FormField(label: "Handicap", placeholder: "e.g. 14.2", text: $handicap, keyboard: .decimalPad)
                        .padding(.horizontal, 24)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("About You")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.gmTextSecondary)

                        TextEditor(text: $bio)
                            .frame(height: 80)
                            .padding(8)
                            .background(Color.gmLightGreen.opacity(0.5))
                            .cornerRadius(10)
                            .scrollContentBackground(.hidden)
                    }
                    .padding(.horizontal, 24)

                    Spacer()

                    nextButton(enabled: !handicap.isEmpty)
                }
                .tag(1)

                // Step 3: Home Course
                VStack(spacing: 24) {
                    Spacer()

                    Text("Your Home Course")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.gmTextPrimary)

                    Text("This is the course you'll invite matches to play")
                        .font(.subheadline)
                        .foregroundColor(.gmTextSecondary)

                    FormField(label: "Course Name", placeholder: "e.g. Royal Melbourne", text: $selectedCourse)
                        .padding(.horizontal, 24)

                    HStack(spacing: 12) {
                        FormField(label: "City", placeholder: "Melbourne", text: $courseCity)
                        FormField(label: "State", placeholder: "VIC", text: $courseState)
                    }
                    .padding(.horizontal, 24)

                    // Course type picker
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Course Type")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.gmTextSecondary)

                        Picker("Course Type", selection: $courseType) {
                            ForEach(GolferProfile.CourseType.allCases, id: \.self) { type in
                                Text(type.rawValue).tag(type)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
                    .padding(.horizontal, 24)

                    Spacer()

                    nextButton(enabled: !selectedCourse.isEmpty && !courseCity.isEmpty)
                }
                .tag(2)

                // Step 4: Confirmation
                VStack(spacing: 24) {
                    Spacer()

                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.gmGreen)

                    Text("You're all set!")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.gmTextPrimary)

                    Text("Start swiping to find golfers who want to play your course")
                        .font(.subheadline)
                        .foregroundColor(.gmTextSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)

                    // Summary card
                    VStack(spacing: 12) {
                        HStack {
                            Text(name.isEmpty ? "Your Name" : name)
                                .font(.headline)
                            Spacer()
                            if let hcp = Double(handicap) {
                                HandicapBadge(handicap: hcp)
                            }
                        }

                        if !selectedCourse.isEmpty {
                            CourseInfoBadge(
                                courseName: selectedCourse,
                                city: courseCity.isEmpty ? "City" : courseCity,
                                state: courseState.isEmpty ? "ST" : courseState,
                                courseType: courseType
                            )
                        }
                    }
                    .padding()
                    .background(Color.gmLightGreen.opacity(0.3))
                    .cornerRadius(16)
                    .padding(.horizontal, 24)

                    Spacer()

                    Button {
                        appState.hasCompletedProfileSetup = true
                    } label: {
                        Text("Start Matching")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.gmGreen)
                            .cornerRadius(14)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 32)
                }
                .tag(3)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: currentStep)
        }
        .background(Color.white)
    }

    func nextButton(enabled: Bool) -> some View {
        Button {
            withAnimation {
                currentStep += 1
            }
        } label: {
            Text("Continue")
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(enabled ? Color.gmGreen : Color.gray.opacity(0.3))
                .cornerRadius(14)
        }
        .disabled(!enabled)
        .padding(.horizontal, 24)
        .padding(.bottom, 32)
    }
}

#Preview {
    ProfileSetupView()
        .environmentObject(AppState())
}
