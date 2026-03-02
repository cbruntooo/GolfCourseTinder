import Foundation

struct GolferProfile: Identifiable, Hashable {
    let id: UUID
    var name: String
    var age: Int
    var bio: String
    var handicap: Double
    var homeCourseName: String
    var homeCourseCity: String
    var homeCourseState: String
    var courseType: CourseType
    var memberSince: Int
    var profileImageName: String

    enum CourseType: String, CaseIterable {
        case privateClub = "Private"
        case semiPrivate = "Semi-Private"
        case publicCourse = "Public"
    }
}
