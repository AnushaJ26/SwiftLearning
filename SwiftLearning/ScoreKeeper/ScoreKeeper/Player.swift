//
//  Player.swift
//  ScoreKeeper
//
//  Created by Apple on 16/12/26.
//
import Foundation
struct Player:Identifiable{
    
    let id=UUID()
    var name:String
    var score:Int
}
