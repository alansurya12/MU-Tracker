import SwiftUI

struct NewsView: View {
    @EnvironmentObject private var store: DataStore
    @Environment(\.openURL) private var openURL

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(store.news) { item in
                        Button {
                            if let url = URL(string: item.urlString) {
                                openURL(url)
                            }
                        } label: {
                            VStack(alignment: .leading, spacing: 6) {
                                HStack {
                                    Text(item.source.uppercased())
                                        .font(.caption2.weight(.bold))
                                        .foregroundStyle(.red)
                                    Spacer()
                                    Text(item.publishedAt)
                                        .font(.caption2)
                                        .foregroundStyle(.secondary)
                                }
                                Text(item.title)
                                    .font(.subheadline.weight(.bold))
                                    .foregroundStyle(.white)
                                    .multilineTextAlignment(.leading)
                                if !item.summary.isEmpty {
                                    Text(item.summary)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(3)
                                        .multilineTextAlignment(.leading)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        .listRowBackground(Color.white.opacity(0.05))
                    }
                } footer: {
                    Text(store.lastNewsUpdate)
                        .font(.caption2)
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Color(red: 0.04, green: 0.06, blue: 0.10).ignoresSafeArea())
            .navigationTitle("Berita Man Utd")
            .refreshable {
                await store.refreshLiveNews()
            }
            .task {
                await store.refreshLiveNews()
            }
        }
    }
}
