//
//  Item.swift
//  app1
//
//  Created by Apple on 17/12/26.
//

import Foundation
import SwiftData
@Model
final class Item{
    var title:String
    var dob:Date
    var designation: String
    var timestamp:Date
        
    init(title: String, dob: Date, designation: String, timestamp: Date) {
            self.title = title
            self.dob = dob
            self.designation = designation
            self.timestamp = timestamp
    }
}
