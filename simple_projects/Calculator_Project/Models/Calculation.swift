//
//  Calculation.swift
//  simple_projects
//
//  Created by Apple on 16/12/26.
//




//models:a model represents the data our application works with
//For example, when someone calculates:
//
//20 + 10 = 30
//
//We have four pieces of information:
//- First number: 20
//- Operator: +
//- Second number: 10
//- Result: 30
//We need a structure to represent this information.
//
//That's why we're creating a model called Calculation.



// we need 4 properties to store information

//A struct is a value type in Swift. It groups related data together.

import Foundation

struct Calculation{
    let firstNumber:Double
    let operation: String
    let secondNumber:Double
    let result:Double
}
