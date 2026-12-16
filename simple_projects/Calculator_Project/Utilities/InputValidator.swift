//
//  InputValidator.swift
//  simple_projects
//
//  Created by Apple on 16/12/26.
//


import Foundation

struct InputValidator {

    func validateNumber(_ input: String) -> Double? {
        return Double(input)
    }

    func validateOperator(_ input: String) -> Bool {
        return ["+", "-", "*", "/"].contains(input)
    }
}
