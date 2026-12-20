import SwiftUI

struct StandingsView: View {
    @EnvironmentObject private var store: DataStore
    @State private var selectedLeague = 0

    private var rows: [StandingRow] {
        selectedLeague == 0 ? store.eplStandings : store.uclStandings
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Picker("Kompetisi", selection: $selectedLeague) {
                    Text("Premier League").tag(0)
                    Text("Champions League").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                List {
                    HStack {
                        Text("#").frame(width: 24, alignment: .leading)
                        Text("Klub")
                        Spacer()
                        Text("M").frame(width: 26, alignment: .trailing)
                        Text("SG").frame(width: 34, alignment: .trailing)
                        Text("Poin").frame(width: 36, alignment: .trailing)
                    }
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(.secondary)
                    .listRowBackground(Color.clear)

                    ForEach(rows) { row in
                        HStack {
                            Text("\(row.position)")
                                .font(.caption.monospacedDigit().weight(.semibold))
                                .frame(width: 24, alignment: .leading)
                            Text(row.team)
                                .font(.caption.weight(row.isManUtd ? .bold : .medium))
                                .lineLimit(1)
                            Spacer()
                            Text("\(row.played)")
                                .font(.caption.monospacedDigit())
                                .frame(width: 26, alignment: .trailing)
                            Text(row.goalDifference >= 0 ? "+\(row.goalDifference)" : "\(row.goalDifference)")
                                .font(.caption.monospacedDigit())
                                .frame(width: 34, alignment: .trailing)
                            Text("\(row.points)")
                                .font(.caption.monospacedDigit().weight(.bold))
                                .frame(width: 36, alignment: .trailing)
                        }
                        .foregroundStyle(row.isManUtd ? Color(red: 0.99, green: 0.88, blue: 0.13) : .white)
                        .listRowBackground(row.isManUtd ? Color.red.opacity(0.28) : Color.white.opacity(0.05))
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
            .background(Color(red: 0.04, green: 0.06, blue: 0.10).ignoresSafeArea())
            .navigationTitle("Klasemen")
        }
    }
}
