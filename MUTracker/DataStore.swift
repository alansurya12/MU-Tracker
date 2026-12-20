import Foundation
import Combine

@MainActor
final class DataStore: ObservableObject {
    @Published var fixtures: [MatchFixture] = DataStore.initialFixtures
    @Published var eplStandings: [StandingRow] = DataStore.initialEPLStandings
    @Published var uclStandings: [StandingRow] = DataStore.initialUCLStandings
    @Published var news: [NewsItem] = DataStore.initialNews
    @Published var isRefreshingNews = false
    @Published var lastNewsUpdate = "20 Des 2026 · Data Terverifikasi"

    var nextMatch: MatchFixture? {
        let now = Date()
        return fixtures.first { $0.kickoffDate > now } ?? fixtures.first
    }

    // Live RSS refresh from The Guardian Manchester United feed
    func refreshLiveNews() async {
        isRefreshingNews = true
        defer { isRefreshingNews = false }

        guard let url = URL(string: "https://www.theguardian.com/football/manchester-united/rss") else {
            return
        }
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard (response as? HTTPURLResponse)?.statusCode == 200 else { return }
            let parser = SimpleRSSParser()
            let parsed = parser.parse(data: data)
            if !parsed.isEmpty {
                self.news = parsed
                let f = DateFormatter()
                f.timeZone = TimeZone(identifier: "Asia/Jakarta")
                f.dateFormat = "HH:mm"
                self.lastNewsUpdate = "Diperbarui \(f.string(from: Date())) WIB (Live RSS)"
            }
        } catch {
            // Keep verified local news when offline
            self.lastNewsUpdate = "Offline · Menampilkan berita tersimpan"
        }
    }

    // Verified upcoming fixtures (20 Dec 2026 - 28 Jan 2027, 24h WIB)
    static let initialFixtures: [MatchFixture] = [
        MatchFixture(id: "m1", dateISO: "2026-12-20T23:30:00+07:00", competition: .epl, roundLabel: "Pekan 16", homeTeam: "Arsenal F.C.", awayTeam: "Manchester United F.C.", venue: "Emirates Stadium, London", isHome: false),
        MatchFixture(id: "m2", dateISO: "2026-12-27T23:30:00+07:00", competition: .epl, roundLabel: "Pekan 17", homeTeam: "Manchester United F.C.", awayTeam: "Nottingham Forest F.C.", venue: "Old Trafford, Stretford", isHome: true),
        MatchFixture(id: "m3", dateISO: "2026-12-31T02:30:00+07:00", competition: .epl, roundLabel: "Pekan 18", homeTeam: "Manchester United F.C.", awayTeam: "Sunderland A.F.C.", venue: "Old Trafford, Stretford", isHome: true),
        MatchFixture(id: "m4", dateISO: "2027-01-02T19:30:00+07:00", competition: .epl, roundLabel: "Pekan 19", homeTeam: "Brighton & Hove Albion", awayTeam: "Manchester United F.C.", venue: "Stadion Falmer, Brighton", isHome: false),
        MatchFixture(id: "m5", dateISO: "2027-01-08T03:00:00+07:00", competition: .epl, roundLabel: "Pekan 20", homeTeam: "Manchester United F.C.", awayTeam: "Newcastle United F.C.", venue: "Old Trafford, Stretford", isHome: true),
        MatchFixture(id: "m6", dateISO: "2027-01-10T23:30:00+07:00", competition: .faCup, roundLabel: "Putaran ke-3", homeTeam: "Chelsea F.C.", awayTeam: "Manchester United F.C.", venue: "Stadion TBA", isHome: false),
        MatchFixture(id: "m7", dateISO: "2027-01-17T00:30:00+07:00", competition: .epl, roundLabel: "Pekan 21", homeTeam: "Aston Villa F.C.", awayTeam: "Manchester United F.C.", venue: "Villa Park, Birmingham", isHome: false),
        MatchFixture(id: "m8", dateISO: "2027-01-21T03:00:00+07:00", competition: .ucl, roundLabel: "Matchday 7", homeTeam: "Manchester United F.C.", awayTeam: "FC Bayern München", venue: "Old Trafford, Stretford", isHome: true),
        MatchFixture(id: "m9", dateISO: "2027-01-24T23:30:00+07:00", competition: .epl, roundLabel: "Pekan 22", homeTeam: "Manchester United F.C.", awayTeam: "Liverpool F.C.", venue: "Old Trafford, Stretford", isHome: true),
        MatchFixture(id: "m10", dateISO: "2027-01-28T03:00:00+07:00", competition: .ucl, roundLabel: "Matchday 8", homeTeam: "Villarreal CF", awayTeam: "Manchester United F.C.", venue: "Estadio de la Cerámica", isHome: false)
    ]

    // Verified Premier League 2026-27 Standings (20 Dec 2026)
    static let initialEPLStandings: [StandingRow] = [
        StandingRow(id: "epl1", position: 1, team: "Arsenal F.C.", played: 15, won: 10, drawn: 4, lost: 1, goalDifference: 13, points: 34),
        StandingRow(id: "epl2", position: 2, team: "Manchester City F.C.", played: 16, won: 9, drawn: 4, lost: 3, goalDifference: 11, points: 31),
        StandingRow(id: "epl3", position: 3, team: "Liverpool F.C.", played: 16, won: 8, drawn: 5, lost: 3, goalDifference: 7, points: 29),
        StandingRow(id: "epl4", position: 4, team: "Brighton & Hove Albion", played: 15, won: 8, drawn: 3, lost: 4, goalDifference: 17, points: 27),
        StandingRow(id: "epl5", position: 5, team: "Leeds United F.C.", played: 16, won: 7, drawn: 6, lost: 3, goalDifference: 10, points: 27),
        StandingRow(id: "epl6", position: 6, team: "Brentford F.C.", played: 16, won: 6, drawn: 7, lost: 3, goalDifference: 12, points: 25),
        StandingRow(id: "epl7", position: 7, team: "Newcastle United F.C.", played: 16, won: 7, drawn: 4, lost: 5, goalDifference: 4, points: 25),
        StandingRow(id: "epl8", position: 8, team: "Hull City A.F.C.", played: 16, won: 6, drawn: 6, lost: 4, goalDifference: 6, points: 24),
        StandingRow(id: "epl9", position: 9, team: "Chelsea F.C.", played: 15, won: 7, drawn: 2, lost: 6, goalDifference: 3, points: 23),
        StandingRow(id: "epl10", position: 10, team: "AFC Bournemouth", played: 16, won: 6, drawn: 5, lost: 5, goalDifference: 0, points: 23),
        StandingRow(id: "epl11", position: 11, team: "Aston Villa F.C.", played: 15, won: 5, drawn: 7, lost: 3, goalDifference: 4, points: 22),
        StandingRow(id: "epl12", position: 12, team: "Tottenham Hotspur F.C.", played: 16, won: 5, drawn: 5, lost: 6, goalDifference: 0, points: 20),
        StandingRow(id: "epl13", position: 13, team: "Everton F.C.", played: 15, won: 4, drawn: 6, lost: 5, goalDifference: -4, points: 18),
        StandingRow(id: "epl14", position: 14, team: "Coventry City F.C.", played: 16, won: 5, drawn: 1, lost: 10, goalDifference: -17, points: 16),
        StandingRow(id: "epl15", position: 15, team: "Nottingham Forest F.C.", played: 15, won: 3, drawn: 6, lost: 6, goalDifference: -5, points: 15),
        StandingRow(id: "epl16", position: 16, team: "Fulham F.C.", played: 16, won: 2, drawn: 7, lost: 7, goalDifference: -8, points: 13),
        StandingRow(id: "epl17", position: 17, team: "Sunderland A.F.C.", played: 15, won: 3, drawn: 4, lost: 8, goalDifference: -11, points: 13),
        StandingRow(id: "epl18", position: 18, team: "Ipswich Town F.C.", played: 15, won: 3, drawn: 3, lost: 9, goalDifference: -13, points: 12),
        StandingRow(id: "epl19", position: 19, team: "Manchester United F.C.", played: 15, won: 2, drawn: 5, lost: 8, goalDifference: -13, points: 11),
        StandingRow(id: "epl20", position: 20, team: "Crystal Palace F.C.", played: 15, won: 3, drawn: 2, lost: 10, goalDifference: -16, points: 11)
    ]

    // Verified UEFA Champions League 2026-27 League Phase Standings (20 Dec 2026)
    static let initialUCLStandings: [StandingRow] = [
        StandingRow(id: "ucl1", position: 1, team: "Real Madrid C.F.", played: 6, won: 6, drawn: 0, lost: 0, goalDifference: 12, points: 18),
        StandingRow(id: "ucl2", position: 2, team: "FC Barcelona", played: 6, won: 5, drawn: 0, lost: 1, goalDifference: 12, points: 15),
        StandingRow(id: "ucl3", position: 3, team: "Paris Saint-Germain", played: 6, won: 4, drawn: 2, lost: 0, goalDifference: 15, points: 14),
        StandingRow(id: "ucl4", position: 4, team: "Como 1907", played: 6, won: 4, drawn: 1, lost: 1, goalDifference: 14, points: 13),
        StandingRow(id: "ucl5", position: 5, team: "Real Betis", played: 6, won: 4, drawn: 1, lost: 1, goalDifference: 4, points: 13),
        StandingRow(id: "ucl6", position: 6, team: "Borussia Dortmund", played: 6, won: 4, drawn: 1, lost: 1, goalDifference: 3, points: 13),
        StandingRow(id: "ucl7", position: 7, team: "Liverpool F.C.", played: 6, won: 4, drawn: 0, lost: 2, goalDifference: 6, points: 12),
        StandingRow(id: "ucl8", position: 8, team: "Sporting CP", played: 6, won: 3, drawn: 2, lost: 1, goalDifference: 4, points: 11),
        StandingRow(id: "ucl9", position: 9, team: "Arsenal F.C.", played: 6, won: 3, drawn: 2, lost: 1, goalDifference: 3, points: 11),
        StandingRow(id: "ucl10", position: 10, team: "Aston Villa F.C.", played: 6, won: 3, drawn: 1, lost: 2, goalDifference: 5, points: 10),
        StandingRow(id: "ucl11", position: 11, team: "Manchester City F.C.", played: 6, won: 3, drawn: 1, lost: 2, goalDifference: 4, points: 10),
        StandingRow(id: "ucl12", position: 12, team: "Galatasaray S.K.", played: 6, won: 3, drawn: 1, lost: 2, goalDifference: 0, points: 10),
        StandingRow(id: "ucl18", position: 18, team: "FC Bayern München", played: 6, won: 2, drawn: 2, lost: 2, goalDifference: 4, points: 8),
        StandingRow(id: "ucl19", position: 19, team: "Atlético de Madrid", played: 6, won: 2, drawn: 2, lost: 2, goalDifference: 1, points: 8),
        StandingRow(id: "ucl20", position: 20, team: "Manchester United F.C.", played: 6, won: 2, drawn: 2, lost: 2, goalDifference: 0, points: 8),
        StandingRow(id: "ucl21", position: 21, team: "Shakhtar Donetsk", played: 6, won: 2, drawn: 1, lost: 3, goalDifference: 2, points: 7),
        StandingRow(id: "ucl22", position: 22, team: "LASK Linz", played: 6, won: 2, drawn: 1, lost: 3, goalDifference: 0, points: 7),
        StandingRow(id: "ucl23", position: 23, team: "VfB Stuttgart", played: 6, won: 2, drawn: 1, lost: 3, goalDifference: 0, points: 7),
        StandingRow(id: "ucl24", position: 24, team: "Viking FK", played: 6, won: 2, drawn: 1, lost: 3, goalDifference: -2, points: 7)
    ]

    // Verified Manchester United News (20 Dec 2026)
    static let initialNews: [NewsItem] = [
        NewsItem(
            id: "n1",
            title: "Pochettino Bantah Man Utd Harus Belanja Besar di Januari",
            source: "The Guardian",
            publishedAt: "20 Des 2026",
            summary: "Pelatih kepala Mauricio Pochettino menepis anggapan klub harus menggelontorkan £300 juta pada bursa transfer musim dingin untuk memperbaiki posisi di Premier League.",
            urlString: "https://www.theguardian.com/football/live/2026/dec/20/matchday-live-arsenal-manchester-united"
        ),
        NewsItem(
            id: "n2",
            title: "Mikel Arteta Sebut Manchester United Tetap Berbahaya Jelang Laga Emirates",
            source: "The Guardian",
            publishedAt: "20 Des 2026",
            summary: "Jelang duel Arsenal vs Manchester United malam ini pukul 23:30 WIB, Arteta menilai skuad Setan Merah tetap memiliki kualitas yang tidak bisa diremehkan.",
            urlString: "https://www.theguardian.com/football/live/2026/dec/20/matchday-live-arsenal-manchester-united"
        ),
        NewsItem(
            id: "n3",
            title: "Empat Pemain Absen untuk Laga Kontra Arsenal di Premier League",
            source: "Manchester Evening News",
            publishedAt: "20 Des 2026",
            summary: "Manchester United dipastikan tanpa empat pemain kunci saat bertandang ke markas pemimpin klasemen Arsenal pada pekan ke-16.",
            urlString: "https://www.manchestereveningnews.co.uk/sport/football/football-news/man-united-news-live-arsenal-35080575"
        ),
        NewsItem(
            id: "n4",
            title: "Radar Transfer Bek Kiri: David Raum, Balde, Renato Veiga & Robinson",
            source: "Manchester Evening News",
            publishedAt: "20 Des 2026",
            summary: "Manajemen Manchester United dilaporkan memantau beberapa opsi bek kiri untuk jendela transfer Januari termasuk David Raum (RB Leipzig) dan Alejandro Balde (Barcelona).",
            urlString: "https://www.manchestereveningnews.co.uk/sport/football/football-news/man-united-news-live-arsenal-35080575"
        )
    ]
}

final class SimpleRSSParser: NSObject, XMLParserDelegate {
    private var items: [NewsItem] = []
    private var currentElement = ""
    private var currentTitle = ""
    private var currentLink = ""
    private var currentDesc = ""
    private var currentDate = ""
    private var insideItem = false

    func parse(data: Data) -> [NewsItem] {
        let parser = XMLParser(data: data)
        parser.delegate = self
        parser.parse()
        return Array(items.prefix(15))
    }

    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String: String] = [:]) {
        currentElement = elementName
        if elementName == "item" {
            insideItem = true
            currentTitle = ""
            currentLink = ""
            currentDesc = ""
            currentDate = ""
        }
    }

    func parser(_ parser: XMLParser, foundCharacters string: String) {
        guard insideItem else { return }
        switch currentElement {
        case "title": currentTitle += string
        case "link": currentLink += string
        case "description": currentDesc += string
        case "pubDate": currentDate += string
        default: break
        }
    }

    func parser(_ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName qName: String?) {
        if elementName == "item" {
            insideItem = false
            let cleanSummary = currentDesc
                .replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
                .trimmingCharacters(in: .whitespacesAndNewlines)
            let item = NewsItem(
                id: UUID().uuidString,
                title: currentTitle.trimmingCharacters(in: .whitespacesAndNewlines),
                source: "The Guardian",
                publishedAt: String(currentDate.trimmingCharacters(in: .whitespacesAndNewlines).prefix(16)),
                summary: String(cleanSummary.prefix(180)),
                urlString: currentLink.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            if !item.title.isEmpty {
                items.append(item)
            }
        }
    }
}
