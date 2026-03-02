import Foundation

struct MockData {
    static let currentUser = GolferProfile(
        id: UUID(),
        name: "Craig B.",
        age: 32,
        bio: "Weekend warrior looking to play new courses. Love a good links course.",
        handicap: 14.2,
        homeCourseName: "Royal Melbourne",
        homeCourseCity: "Melbourne",
        homeCourseState: "VIC",
        courseType: .privateClub,
        memberSince: 2020,
        profileImageName: "person.circle.fill"
    )

    static let golfers: [GolferProfile] = [
        GolferProfile(
            id: UUID(),
            name: "Mike T.",
            age: 28,
            bio: "Scratch golfer who enjoys a challenge. Always down to play somewhere new. Let's trade rounds!",
            handicap: 2.1,
            homeCourseName: "Augusta National",
            homeCourseCity: "Augusta",
            homeCourseState: "GA",
            courseType: .privateClub,
            memberSince: 2019,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Sarah K.",
            age: 34,
            bio: "Former college golfer. Love meeting new people on the course. My home course has ocean views you won't forget.",
            handicap: 6.4,
            homeCourseName: "Pebble Beach",
            homeCourseCity: "Pebble Beach",
            homeCourseState: "CA",
            courseType: .publicCourse,
            memberSince: 2021,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "James W.",
            age: 45,
            bio: "Business exec who lives for Saturday morning tee times. Happy to host at my club anytime.",
            handicap: 10.8,
            homeCourseName: "Winged Foot",
            homeCourseCity: "Mamaroneck",
            homeCourseState: "NY",
            courseType: .privateClub,
            memberSince: 2015,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Emma L.",
            age: 29,
            bio: "Picked up golf 3 years ago and now I'm hooked. Looking for laid-back playing partners.",
            handicap: 18.5,
            homeCourseName: "Bethpage Black",
            homeCourseCity: "Farmingdale",
            homeCourseState: "NY",
            courseType: .publicCourse,
            memberSince: 2023,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "David R.",
            age: 38,
            bio: "Golf is my therapy. I play 4 times a week. Always looking for a new course to conquer.",
            handicap: 4.7,
            homeCourseName: "Pine Valley",
            homeCourseCity: "Pine Valley",
            homeCourseState: "NJ",
            courseType: .privateClub,
            memberSince: 2017,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Lisa M.",
            age: 31,
            bio: "Desert golf lover. If you haven't played the Southwest, you're missing out. Come visit!",
            handicap: 12.3,
            homeCourseName: "Troon North",
            homeCourseCity: "Scottsdale",
            homeCourseState: "AZ",
            courseType: .semiPrivate,
            memberSince: 2020,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Tom H.",
            age: 52,
            bio: "Retired and golfing every day. My course is one of the best kept secrets in the Carolinas.",
            handicap: 8.1,
            homeCourseName: "Kiawah Island Ocean",
            homeCourseCity: "Kiawah Island",
            homeCourseState: "SC",
            courseType: .privateClub,
            memberSince: 2012,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Rachel P.",
            age: 27,
            bio: "Just broke 80 for the first time! Looking to celebrate on a new course.",
            handicap: 9.6,
            homeCourseName: "TPC Sawgrass",
            homeCourseCity: "Ponte Vedra Beach",
            homeCourseState: "FL",
            courseType: .semiPrivate,
            memberSince: 2022,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Chris B.",
            age: 41,
            bio: "Pacific Northwest golf is underrated. Come see why. I'll bring the rain gear.",
            handicap: 15.0,
            homeCourseName: "Bandon Dunes",
            homeCourseCity: "Bandon",
            homeCourseState: "OR",
            courseType: .publicCourse,
            memberSince: 2018,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Nicole F.",
            age: 36,
            bio: "Teaching pro turned competitive amateur. I promise to give you at least one swing tip.",
            handicap: 1.2,
            homeCourseName: "Streamsong Blue",
            homeCourseCity: "Bowling Green",
            homeCourseState: "FL",
            courseType: .publicCourse,
            memberSince: 2019,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Alex G.",
            age: 33,
            bio: "Tech bro who found golf. Now it's all I talk about. My club has a sick 19th hole.",
            handicap: 20.4,
            homeCourseName: "The Olympic Club",
            homeCourseCity: "San Francisco",
            homeCourseState: "CA",
            courseType: .privateClub,
            memberSince: 2023,
            profileImageName: "person.circle.fill"
        ),
        GolferProfile(
            id: UUID(),
            name: "Jennifer S.",
            age: 44,
            bio: "Golf widow turned golfer. Now my husband and I compete for tee times. Always up for new courses.",
            handicap: 22.1,
            homeCourseName: "Whistling Straits",
            homeCourseCity: "Haven",
            homeCourseState: "WI",
            courseType: .publicCourse,
            memberSince: 2021,
            profileImageName: "person.circle.fill"
        ),
    ]

    static let sampleMatches: [Match] = {
        let calendar = Calendar.current
        return [
            Match(
                golfer: golfers[1], // Sarah K.
                matchDate: calendar.date(byAdding: .day, value: -1, to: Date())!,
                lastMessage: "Sounds great! How about next Saturday at 8am?",
                messages: [
                    ChatMessage(text: "Hey! Love your course. I've always wanted to play Pebble Beach!", isFromCurrentUser: true, timestamp: calendar.date(byAdding: .hour, value: -25, to: Date())!),
                    ChatMessage(text: "You'd love it! The views on 7 and 8 are incredible. What's your home course like?", isFromCurrentUser: false, timestamp: calendar.date(byAdding: .hour, value: -24, to: Date())!),
                    ChatMessage(text: "Royal Melbourne is a classic links-style course. Very strategic. Want to set up a swap?", isFromCurrentUser: true, timestamp: calendar.date(byAdding: .hour, value: -23, to: Date())!),
                    ChatMessage(text: "Sounds great! How about next Saturday at 8am?", isFromCurrentUser: false, timestamp: calendar.date(byAdding: .hour, value: -22, to: Date())!),
                ],
                isNew: false
            ),
            Match(
                golfer: golfers[4], // David R.
                matchDate: calendar.date(byAdding: .hour, value: -3, to: Date())!,
                lastMessage: "Pine Valley is a bucket list course for me!",
                messages: [
                    ChatMessage(text: "Pine Valley is a bucket list course for me!", isFromCurrentUser: true, timestamp: calendar.date(byAdding: .hour, value: -3, to: Date())!),
                ],
                isNew: false
            ),
            Match(
                golfer: golfers[7], // Rachel P.
                matchDate: Date(),
                isNew: true
            ),
            Match(
                golfer: golfers[9], // Nicole F.
                matchDate: Date(),
                isNew: true
            ),
        ]
    }()
}
