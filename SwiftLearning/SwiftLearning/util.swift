//
//  util.swift
//  SwiftLearning
//
//  Created by Apple on 15/12/26.
//
import Foundation
class CustomUtil{
    func validateInput(_ name:String)->Bool{
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            print("Invalid input")
            return false
        }
        return true
    }
}
