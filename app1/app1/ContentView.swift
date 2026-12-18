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
    @State private var showAlert = false
    @State private var selectedDOB = Date()
    @State private var selectedDesignation = "Developer"
    
    private let designations = [
        "Developer",
        "Designer",
        "Tester",
        "Manager",
        "Data Analyst",
        "Team Lead"
    ]
    
    
    var body: some View {
        NavigationSplitView{
            List{
                TextField("Enter name",text:$newItemTitle)
                DatePicker(
                    "Date of Birth",
                    selection: $selectedDOB,
                    in: ...Date(),
                    displayedComponents: .date
                )
                Picker("Designation", selection: $selectedDesignation) {
                    ForEach(designations, id: \.self) { designation in
                        Text(designation)
                            .tag(designation)
                    }
                }
                .pickerStyle(.wheel)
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

                            Text("DOB: \(item.dob, format: .dateTime.day().month().year())")
                                .font(.subheadline)
                            
                            
                            Text("Designation: \(item.designation)")
                                .font(.subheadline)

                            Text("Created: \(item.timestamp, format: .dateTime)")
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
        .alert("Validation Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Item name can't be empty!")
        }
    }
    
    private func addItem() {
        let trimmedTitle = newItemTitle.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedTitle.isEmpty else {
            showAlert = true
            return
        }

        withAnimation {
            let newItem = Item(
                title: trimmedTitle,
                dob: selectedDOB,
                designation: selectedDesignation,
                timestamp: Date()
            )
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
