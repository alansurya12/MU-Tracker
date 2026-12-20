import Foundation

enum Competition: String, CaseIterable, Identifiable {
    case all = "Semua"
    case epl = "Liga Utama Inggris"
    case ucl = "Liga Champions UEFA"
    case faCup = "Piala FA"

    var id: String { rawValue }

    var shortLabel: String {
        switch self {
        case .all: return "Semua"
        case .epl: return "Premier League"
        case .ucl: return "UCL"
        case .faCup: return "Piala FA"
        }
    }
}

struct MatchFixture: Identifiable, Hashable {
    let id: String
    let dateISO: String
    let competition: Competition
    let roundLabel: String
    let homeTeam: String
    let awayTeam: String
    let venue: String
    let isHome: Bool

    var kickoffDate: Date {
        let formatter = ISO8601DateFormatter()
        return formatter.date(from: dateISO) ?? Date()
    }

    var wibTime24: String {
        let f = DateFormatter()
        f.timeZone = TimeZone(identifier: "Asia/Jakarta")
        f.dateFormat = "HH:mm"
        return "\(f.string(from: kickoffDate)) WIB"
    }

    var wibDateLabel: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "id_ID")
        f.timeZone = TimeZone(identifier: "Asia/Jakarta")
        f.dateFormat = "EEE, d MMM yyyy"
        return f.string(from: kickoffDate)
    }
}

struct StandingRow: Identifiable, Hashable {
    let id: String
    let position: Int
    let team: String
    let played: Int
    let won: Int
    let drawn: Int
    let lost: Int
    let goalDifference: Int
    let points: Int

    var isManUtd: Bool {
        team.lowercased().contains("manchester united")
    }
}

struct NewsItem: Identifiable, Hashable {
    let id: String
    let title: String
    let source: String
    let publishedAt: String
    let summary: String
    let urlString: String
}
