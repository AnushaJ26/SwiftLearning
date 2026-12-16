//
//  CalculatorError.swift
//  simple_projects
//
//  Created by Apple on 16/12/26.
//

//Before creating our CalculatorService, we need to understand something important.

//What happens if someone tries to divide 10 by 0?
//
//Or enters an unsupported operator like %?
//
//Our application needs a way to represent these errors.
//
//That's why we have an Errors folder.


enum CalculatorError:Error{
    case invalidOperator
    case divisionByZero
}
