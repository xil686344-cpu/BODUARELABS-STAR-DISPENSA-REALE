import SwiftUI

struct Ricetta: Identifiable, Codable {
    var id: String
    var title: String
    var needs: [String]
    var identifiedID: String { id }
}

final class DispensaStore: ObservableObject {
    @Published var pantry: [String] = []
    @Published var recipes: [Ricetta] = []
    private var url: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("dispensa.json")
    }
    init() { load() }
    func load() {
        guard let d = try? Data(contentsOf: url),
              let v = try? JSONDecoder().decode([String: [String]].self, from: d) else { return }
        pantry = v["pantry"] ?? []
    }
    func save() {
        let v = ["pantry": pantry]
        if let d = try? JSONEncoder().encode(v) { try? d.write(to: url) }
    }
    func coverage(_ r: Ricetta) -> (have: Int, missing: [String]) {
        let h = Set(pantry.map { $0.lowercased() })
        let miss = r.needs.filter { !h.contains($0.lowercased()) }
        return (r.needs.count - miss.count, miss)
    }
}

@main
struct DispensaApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @StateObject private var store = DispensaStore()
    @State private var nuovo = ""
    var body: some View {
        HSplitView {
            VStack {
                Text("Dispensa").font(.headline)
                List {
                    ForEach(store.pantry, id: \.self) { p in Text(p) }
                        .onDelete { store.pantry.remove(atOffsets: $0); store.save() }
                }
                HStack {
                    TextField("Aggiungi", text: $nuovo)
                    Button("OK") {
                        guard !nuovo.isEmpty else { return }
                        store.pantry.append(nuovo); store.save(); nuovo = ""
                    }
                }.padding()
            }.frame(minWidth: 220)
            VStack {
                Text("Ricette per copertura").font(.headline)
                List {
                    ForEach(store.recipes) { r in
                        let c = store.coverage(r)
                        VStack(alignment: .leading) {
                            Text(r.title).font(.headline)
                            Text(c.missing.isEmpty ? "PRONTA" : "manca: \(c.missing.joined(separator: ", "))")
                                .font(.caption)
                        }
                    }
                }
            }.frame(minWidth: 300)
        }.frame(minWidth: 560, minHeight: 380)
    }
}
