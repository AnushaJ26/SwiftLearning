//
//  AccountType.swift
//  SwiftLearning
//
//  Created by Apple on 15/12/26.
//

enum AccountType: String, Identifiable {
    case SAVING = "SAVINGS"
    case CURRENT = "CURRENT"

    var id: String {rawValue}
}
