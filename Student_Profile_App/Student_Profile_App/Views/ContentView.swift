//
//  ContentView.swift
//  Student_Profile_App
//
//  Created by Apple on 16/12/26.
// This is the first project i am trying to build by my own by learning things 

//import SwiftUI
//
//struct ContentView: View {
//    var body: some View {
//        VStack(spacing:20){
//            Image(systemName: "person.circle.fill").font(.system(size:100)).foregroundStyle(.blue)
//
//            
//            Text("Student Profile").font(.largeTitle).fontWeight(.bold)
//            Text("Welcome to my app!").font(.title2)
//            Text("Let's learn SwiftUI").foregroundStyle(.blue)
//        }
//        .padding()
//    }
//}
//
//#Preview {
//    ContentView()
//}
//


//import SwiftUI
//
//struct ContentView:View {
//    var body: some View {
//        
//        VStack(spacing:20){
//            Image(systemName:"person.crop.circle.fill").font(.system(size:100)).foregroundStyle(.blue)
//            
//            Text("Anusha").font(.largeTitle).fontWeight(.bold)
//            
//            Text("Computer Science Engineering").font(.subheadline).foregroundStyle(.secondary)
//            ProfileDetailView(title:"Age",value:"22")
//            ProfileDetailView(title:"College",value:"KLS VDIT")
//            ProfileDetailView(title:"Course",value: "AI &  ML")
//        }.padding(25)
//            .frame(maxWidth:.infinity)
//            .background(Color.blue.opacity(0.1))
//            .clipShape(RoundedRectangle(cornerRadius: 20))
//            .padding()
//    
//    }
//}
//
//#Preview {
//    ContentView()
//}



// step 3:
// @State: is used to store a value that can change while the view is running.

//import SwiftUI
//
//struct ContentView:View {
//    
//    @State private var studentName=""
//    @State private var savedName = "Student"
//    var body: some View {
//        
//        VStack(spacing:20){
//            Image(systemName:"person.crop.circle.fill").font(.system(size:100)).foregroundStyle(.blue)
//            
//            Text(savedName).font(.largeTitle).fontWeight(.bold)
//            
//            TextField("Enter your name",text:$studentName).textFieldStyle(.roundedBorder)
//                .padding(.horizontal)
//            Button("Update Profile") {
//                savedName = studentName
//            }
//            .disabled(studentName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
//            
//            Text("Computer Science Engineering").font(.subheadline).foregroundStyle(.secondary)
//            ProfileDetailView(title:"Age",value:"22")
//            ProfileDetailView(title:"College",value:"KLS VDIT")
//            ProfileDetailView(title:"Course",value: "AI &  ML")
//        }.padding(25)
//            .frame(maxWidth:.infinity)
//            .background(Color.blue.opacity(0.1))
//            .clipShape(RoundedRectangle(cornerRadius: 20))
//            .padding()
//    
//    }
//}
//
//#Preview {
//    ContentView()
//}


import SwiftUI

struct ContentView:View {
    @State private var studentName = ""
    @State private var savedName = "Anusha"
    @State private var errorMessage: String? = nil
    var body: some View {
        
        VStack(spacing:20){
            
//            let welcomeMessage={
//                print("welcome to student profile App")
//            }
//            Button("show welcome"){
//                welcomeMessage()
//            }
            
//            let displayStudent={
//                (name:String,course:String) in
//                print("Student:\(name)")
//                print("Course:\(course)")
//            }
//            Button("DISPLAY"){
//                displayStudent("Anusha","CSE(AI&ML)")
//            }
            
            
//            Button("show student details"){
//                print("Name:\(studentName)")
//                print("Course:AI&ML")
//                print("college:kls")
//            }
            
            Image(systemName: "person.crop.circle.fill").font(.system(size:100)).foregroundStyle(.blue)
            
            Text(savedName).font(.largeTitle).fontWeight(.bold)
        
            TextField("Enter your name",text:$studentName).textFieldStyle(.roundedBorder).padding(.horizontal)
            
            if let errorMessage{
                Text(errorMessage).foregroundStyle(.red)
            }
            
            Button("Save Changes"){
                
                let cleanName=studentName.trimmingCharacters(in:.whitespacesAndNewlines)
                
                if cleanName.isEmpty{
                    errorMessage="Please enter a valid name"
                }else{
                    savedName=studentName
                }
            }
//
//            Button("Change Name"){
//                studentName="Elisha"
//            }
//            
//            Button("reset name"){
//                studentName="Anusha"
//            }
            
            Text("Computer Science and Engineering(AI & ML)").font(.subheadline).foregroundStyle(.secondary)
            
            ProfileDetailView(title:"Age",value:"22")
            ProfileDetailView(title:"College",value:"KLS VDIT")
            ProfileDetailView(title:"Course",value:"CSE(AI & ML)")
        }.padding()
        
    }
}
#Preview {
    ContentView()
}
