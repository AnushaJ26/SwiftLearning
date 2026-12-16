//
//  main.swift
//  simple_projects
//
//  Created by Apple on 16/12/26.
//


import Foundation

let calculator = CalculatorService()
let validator = InputValidator()

print("Enter first number:")
let firstInput = readLine() ?? ""

guard let firstNumber = validator.validateNumber(firstInput) else {
    print("Invalid first number!")
    exit(1)
}

print("Enter operator (+, -, *, /):")
let operation = readLine() ?? ""

guard validator.validateOperator(operation) else {
    print("Invalid operator!")
    exit(1)
}

print("Enter second number:")
let secondInput = readLine() ?? ""

guard let secondNumber = validator.validateNumber(secondInput) else {
    print("Invalid second number!")
    exit(1)
}

do {
    let result = try calculator.calculate(
        firstNumber: firstNumber,
        operation: operation,
        secondNumber: secondNumber
    )

    print("Result: \(result.result)")

} catch CalculatorError.divisionByZero {
    print("Cannot divide by zero!")

} catch {
    print("Something went wrong: \(error)")
}
