import SwiftUI

struct FixturesView: View {
    @EnvironmentObject private var store: DataStore
    @State private var selectedComp: Competition = .all

    private var filteredFixtures: [MatchFixture] {
        if selectedComp == .all { return store.fixtures }
        return store.fixtures.filter { $0.competition == selectedComp }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    if let next = store.nextMatch {
                        NextMatchHeroCard(match: next)
                    }

                    // Competition Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(Competition.allCases) { comp in
                                Button {
                                    selectedComp = comp
                                } label: {
                                    Text(comp.shortLabel)
                                        .font(.caption.weight(.semibold))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 7)
                                        .background(selectedComp == comp ? Color(red: 0.855, green: 0.161, blue: 0.110) : Color.white.opacity(0.08))
                                        .foregroundStyle(.white)
                                        .clipShape(Capsule())
                                }
                            }
                        }
                        .padding(.horizontal, 2)
                    }

                    // Fixtures List
                    VStack(spacing: 10) {
                        ForEach(filteredFixtures) { m in
                            FixtureRowCard(match: m)
                        }
                    }
                }
                .padding()
            }
            .background(Color(red: 0.04, green: 0.06, blue: 0.10).ignoresSafeArea())
            .navigationTitle("Jadwal Man Utd")
        }
    }
}

private struct NextMatchHeroCard: View {
    let match: MatchFixture

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("LAGA BERIKUTNYA · \(match.competition.shortLabel.uppercased())")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Color(red: 0.99, green: 0.88, blue: 0.13))
                Spacer()
                Text(match.isHome ? "Kandang" : "Tandang")
                    .font(.caption2.weight(.semibold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.white.opacity(0.15))
                    .clipShape(Capsule())
            }

            Text("\(match.homeTeam)\nvs \(match.awayTeam)")
                .font(.title3.weight(.bold))
                .foregroundStyle(.white)

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(match.wibDateLabel)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.85))
                    Text(match.venue)
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.7))
                }
                Spacer()
                Text(match.wibTime24)
                    .font(.headline.monospacedDigit().weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.black.opacity(0.35))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .padding(16)
        .background(
            LinearGradient(
                colors: [Color(red: 0.55, green: 0.07, blue: 0.07), Color(red: 0.15, green: 0.04, blue: 0.05)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.red.opacity(0.35), lineWidth: 1)
        )
    }
}

private struct FixtureRowCard: View {
    let match: MatchFixture

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("\(match.competition.shortLabel) · \(match.roundLabel)")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(badgeColor)
                Spacer()
                Text("\(match.wibDateLabel) · \(match.wibTime24)")
                    .font(.caption2.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
            HStack {
                Text("\(match.homeTeam) vs \(match.awayTeam)")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Spacer()
                Text(match.isHome ? "H" : "A")
                    .font(.caption2.weight(.bold))
                    .frame(width: 22, height: 22)
                    .background(match.isHome ? Color.red.opacity(0.28) : Color.white.opacity(0.1))
                    .clipShape(Circle())
            }
            Text(match.venue)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var badgeColor: Color {
        switch match.competition {
        case .ucl: return .blue
        case .faCup: return .orange
        default: return .red
        }
    }
}
