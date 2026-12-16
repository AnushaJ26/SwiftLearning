//
//  CalculatorService.swift
//  simple_projects
//
//  Created by Apple on 16/12/26.
//

//A service contains the business logic of an application.
//
//For our calculator, it will:
//- Receive two numbers.
//- Receive an operator.
//- Perform the calculation.
//- Return the result.
//- Throw an error when something goes wrong.

import Foundation

struct CalculatorService{
    
    
    func calculate(firstNumber:Double,operation:String,secondNumber:Double)throws->Calculation{
        let result:Double
        switch operation{
        case "+":
            result=firstNumber+secondNumber
        case "-":
            result=firstNumber-secondNumber
        case "*":
            result=firstNumber*secondNumber
        case "/":
            guard secondNumber != 0 else{
                throw CalculatorError.divisionByZero
                
            }
            result=firstNumber/secondNumber
        default:
            throw CalculatorError.invalidOperator
        }
        
        return Calculation(firstNumber: firstNumber, operation: operation, secondNumber: secondNumber, result: result)
    }
}
