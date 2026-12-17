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
    var timestamp:Date
    
    init(title:String,timestamp:Date){
        self.title=title
        self.timestamp=timestamp
    }
}
