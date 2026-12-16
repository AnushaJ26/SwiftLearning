//
//  Item.swift
//  Demo1
//
//  Created by Apple on 15/12/26.
//

import Foundation
import SwiftData

@Model
class Item{
    var timesStamp:Date
    
    init(timesStamp: Date = .now){
        self.timesStamp = timesStamp
    }
}
