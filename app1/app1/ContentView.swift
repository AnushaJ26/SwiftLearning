//
//  ContentView.swift
//  app1
//
//  Created by Apple on 17/12/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    
    @Query private var items:[Item]
    
    
    @State private var newItemTitle=""
    
    var body: some View {
        NavigationSplitView{
            List{
                TextField("Enter item name",text:$newItemTitle)
                ForEach(items){ item in
//                    NavigationLink{
//                    Text("Item at \(item.timestamp, format:Date.FormatStyle(date:.numeric,time:.standard))")
//                    }label: {
//                        Text(item.timestamp,format:Date.FormatStyle(date:.numeric,time:.standard))
//                    }
                    NavigationLink {
                        Text("Item: \(item.title)")
                        
                    } label: {
                        VStack(alignment: .leading) {
                            Text(item.title)
                                .font(.headline)

                            Text(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))
                                .font(.caption)
                        }
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar{
                ToolbarItem(placement:.navigationBarTrailing){
                    EditButton()
                }
                ToolbarItem{
                    Button(action:addItem){
                        Label("Add Item",systemImage:"plus")
                    }
                }
            }
        } detail:{
            Text("select an item")
        }
    }
    
    private func addItem() {
        let trimmedTitle = newItemTitle.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedTitle.isEmpty else {
            return
        }

        withAnimation {
            let newItem = Item(title: trimmedTitle, timestamp: Date())
            modelContext.insert(newItem)
            newItemTitle = ""
        }
    }
    private func deleteItems(offsets:IndexSet){
        withAnimation{
            for index in offsets{
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self,inMemory:true)
}
