//
//  TaskManagerApp.swift
//  TaskManager
//
//  Created by Apple on 12/12/26.
//

//import SwiftUI
//
//@main
//struct TaskManagerApp: App {
//    var body: some Scene {
//        WindowGroup {
//            ContentView()
//        }
//    }
//}


import SwiftUI
import SwiftData

@main
struct TaskManagerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: TaskItem.self)
    }
}
