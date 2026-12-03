import SwiftUI

struct Ricetta: Identifiable, Codable {
    var id: String
    var title: String
    var needs: [String]
}

final class DispensaStore: ObservableObject {
    @Published var pantry: [String] = []
    @Published var recipes: [Ricetta] = [
        Ricetta(id: "aglio-olio", title: "Spaghetti aglio e olio", needs: ["pasta", "aglio", "olio"]),
        Ricetta(id: "frittata", title: "Frittata di cipolle", needs: ["uova", "cipolla", "olio"])
    ]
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
        if let d = try? JSONEncoder().encode(["pantry": pantry]) { try? d.write(to: url) }
    }
    func missing(_ r: Ricetta) -> [String] {
        let h = Set(pantry.map { $0.lowercased() })
        return r.needs.filter { !h.contains($0.lowercased()) }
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
        NavigationView {
            List {
                Section("Dispensa") {
                    ForEach(store.pantry, id: \.self) { Text($0) }
                        .onDelete { store.pantry.remove(atOffsets: $0); store.save() }
                    HStack {
                        TextField("Aggiungi", text: $nuovo)
                        Button("OK") {
                            guard !nuovo.isEmpty else { return }
                            store.pantry.append(nuovo); store.save(); nuovo = ""
                        }
                    }
                }
                Section("Ricette") {
                    ForEach(store.recipes) { r in
                        let m = store.missing(r)
                        VStack(alignment: .leading) {
                            Text(r.title).font(.headline)
                            Text(m.isEmpty ? "PRONTA" : "manca: \(m.joined(separator: ", "))")
                                .font(.caption)
                        }
                    }
                }
            }
            .navigationTitle("Dispensa reale")
        }
    }
}
