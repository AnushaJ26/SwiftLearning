//
//  ProfileDetailView.swift
//  Student_Profile_App
//
//  Created by Apple on 16/12/26.
//

//import SwiftUI
//
//struct ProfileDetailView:View{
//    var title: String
//    var value: String
//    
//    var body: some View{
//        HStack{
//            Text(title).foregroundStyle(.secondary)
//            Spacer()
//            Text(value).fontWeight(.semibold)
//        }
//        .padding(.vertical,8)
//    }
//}

import SwiftUI

struct ProfileDetailView:View{
    var title:String
    var value:String
    
    var body:some View{
        HStack{
            Text(title).foregroundStyle(.secondary)
            Spacer()
            Text(value).fontWeight(.semibold)
        }
        .padding(.vertical,8)
    }
}
