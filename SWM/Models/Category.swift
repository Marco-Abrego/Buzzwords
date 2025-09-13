import Foundation

enum Category: String, CaseIterable, Codable, Identifiable, Hashable {
    case animals = "Animals"
    case food = "Food"
    case nature = "Nature"
    case go = "Go"
    
    var id: String {
        rawValue
    }
    var imageName: String {
        switch self {
        case .animals:
            return "dog"
        case .food:
            return "ham"
        case .nature:
            return "oak"
        case .go:
            return "car"
        }
    }
    var words: [String] {
           switch self {
           case .animals: return ["dog", "cat", "cow", "pig", "fox", "bee"]
           case .food:    return ["ham", "pie", "nut", "ice", "egg", "jam"]
           case .nature:  return ["oak", "bug", "log", "web", "mud", "sun"]
           case .go:      return ["car", "bus", "jet", "van", "sub", "cab"]
           }
       }
}
