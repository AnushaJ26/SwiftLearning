import SwiftUI
import Playgrounds
import SwiftData

struct ContentView: View {

    @Environment(\.modelContext)
    var modelContext
    
    //data binding
    @State  var name:String
    
    @Query
    var items: [Item]

    var body: some View {
        VStack {
            Button(action: { addItem() }, label: { Text("Add Item") })
            
            TextField("Enter your name:",text:$name).textFieldStyle(.roundedBorder).padding(.horizontal)
            
            Text("Hello,\(name)")
        }

        List {
            ForEach(items) {
                item in
                Text(item.timesStamp.formatted())
            }
        }
    }

    func addItem() {
        let item = Item()
        modelContext.insert(item)
    }
}

#Preview {
    ContentView(name:" ")
        .modelContainer(for: Item.self, inMemory: true)
}
