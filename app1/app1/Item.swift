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
    var timestamp:Date
    
    
    init(title:String,dob:Date,timestamp:Date){
        self.title=title
        self.dob=dob
        self.timestamp=timestamp
    }
}
