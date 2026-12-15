//
//  Transaction.swift
//  SwiftLearning
//
//  Created by Apple on 15/12/26.
//


import Foundation

enum TransactionType: String {
    case DEPOSIT = "DEPOSIT"
    case WITHDRAWAL = "WITHDRAWAL"
}

struct Transaction: Identifiable {

    let id: UUID
    let type: TransactionType
    let amount: Double
    let date: Date

    init(type: TransactionType, amount: Double) {
        self.id = UUID()
        self.type = type
        self.amount = amount
        self.date = Date()
    }
}
