//
//  main.swift
//  Swiftpractice
//
//  Created by Apple on 11/12/26.
//


//#-------LAB-01-----------------
//import Foundation
//
//let name="Anusha"
//#name="anu"
//let age=22
//let city="Bangalore"
//
//print("NAME:\(name)")
//print("Age:\(age)")
//print("City:\(city)")

//#----LAB-02----------------
//
//let rawRating:String?="Good"
//if let text=rawRating,let rating=Int(text){
//    print("Rating:\(rating)stars")
//
//}else{
//    print("Rating is missing or invalid")
//}
//
//let fallback=rawRating ?? "No rating"
//print(fallback)

// LAB-03
//struct Progress {
//    var pages = 0
//    var quantity:Int=2
//}
//var first = Progress()
//var second = first
//second.pages = 10
//print(first.quantity, second.pages)
//
//class Session { var pages = 0 }
//let a = Session()
//let b = a
//b.pages = 10
//print(a.pages, b.pages)

//struct Student{
//    var name:String
//    var marks:Int
//
//    func result()->String{
//        marks>=40 ? "Pass":"Fail"
//    }
//}
//
//var anusha=Student(name:"anusha",marks:35)
//print(anusha.result())


//class BankAccount{
//    let holder:String
//    var balance:Double
//
//    init(holder:String,balance:Double){
//        self.holder=holder
//        self.balance=balance
//    }
//
//    func deposite(amount:Double){
//        guard amount>0 else{return}
//        balance+=amount
//    }
//}
//let anusha=BankAccount(holder:"anusha",balance:678.90)
//
//print(anusha.holder,anusha.balance)


//struct Student{
//    var name:String
//    var marks:Int=55
//
//
//    init(name:String,marks:Int){
//        self.name=name
//        self.marks=marks
//    }
//    init(name:String){
//        self.name=name
//        self.marks=50
//    }
//
//    func result()->String{
//            marks>=40 ? "Pass":"Fail"
//        }
//}
//var res=Student(name:"anusha",marks:90)
//print(res.result())


// ENUMS

//protocol Summarizable{
//    var summary:String{get}
//}
//enum ReadingState{
//    case planned
//    case reading(page:Int)
//    case finished
//}
//struct Book:Summarizable{
//    let title:String
//    let state:ReadingState
//    var summary:String{"\(title):\(state)"}
//}
//let book=Book(title:"Dune",state:.reading(page:42))
//print(book.summary)



// PROTOCOLS

//protocol Summarizable{
//    var summary:String{get}
//    var value:Int{get}
//}
//struct Book:Summarizable{
//    let title:String
//    var summary:String{"Book:\(title)"}
//    var value=12
//}
//var book1=Book(title:"Learn")
//print(book1.title)


//CLOSURES

//let names=["Mina","Bo","Kai"]
//let sorted=names.sorted{left,right in left.count<right.count
//}
//print(sorted)


// Error handling with do,try,catch
//enum InputError: Error {
//    case negative
//}
//
//func squareRootInput(_ value: Int) throws -> Int {
//    guard value >= 0 else {
//        throw InputError.negative
//    }
//    return value
//}
//
//do {
//    let result = try squareRootInput(-3)
//    print(result)
//} catch InputError.negative {
//    print("Enter zero or a positive number")
//} catch {
//    print("Unexpected error: \(error)")
//}

//extensions
//extension String{
//    var wordCount:Int{
//        split{$0.isWhitespace}.count
//    }
//}
//let note="Swift reads clearly"
//print(note.wordCount)
//runBankingApp()







//Practice

//Print your name, age and city using three separate print statements.
//let name="anusha"
//var age=22
//let city="Bangalore"
//
//print("NAME:\(name)")
//print("AGE:\(age)")
//print("City:\(city)")
//
//// Create a variable called marks with value 85. Change it to 95 and print it.
//var marks=85
//marks=95
//print("Marks:\(marks)")
//
////Create a constant called college and store your college name. Print it.
//let college="Abc college"
//print("College:\(college)")
//
////Create a variable called food with value Pizza. Change it to Dosa and print it.
//var food="Pizza"
//food="Dosa"
//print("Food:\(food)")


////Create a variable called age with Int data type and value 22. Print it.
//var age:Int=22
//print(age)
//
////Create a constant called percentage with Double data type and value 89.5. Print it.
//
//let percentage:Double=89.5
//print(percentage)
//
//
////Create a variable called name with String data type and store your name.
//
//var name:String="Anusha"
//
////Create a constant called isLearning with Bool data type and assign true.
//
//let isLearning:Bool=true
//
////Create five variables using all five data types and print all their values.
//
//let userName:String="Anusha"
//var userAge:Int=22
//var userSal:Double=5678903.45
//let userMarks:Float=56.5
//let userActive:Bool=true
//print(userName)
//print(userAge)
//print(userSal)
//print(userMarks)
//print(userActive)

//switch
//let day=2
//
//switch day{
//case 1:
//    print("it is day1")
//case 2:
//    print("its day 2")
//case 3:
//    print("it is day 3")
//default:
//    print("invalid day")
//}

//loops
// for in loop
//for variable in range {
//    // Statements
//}
//
//for i in 1...5{
//    print("hello")
//}
//
//for i in 1..<5{
//    print("bye")
//}
//
//for i in 1...5{
//    if i%2==0{
//        print(i)
//    }
//}


//while condition {
//    // Statements
//}

//var i=1
//while i<=5{
//    print(i)
//    i+=1
//}

//repeat {
//    // Statements
//} while condition

//var i=1
//repeat{
//    print(i)
//    i+=1
//
//}while i<=5

//break
//for i in 1...10{
//    if i==5{
//        break
//    }
//    print(i)
//}

//continue
//for i in 1...10{
//    if i==3{
//        continue
//    }
//    print(i)
//}


//Optionals in Swift
//Swift uses Optionals to handle situations where a value might be missing.
//optionals can contains either:actual value or no value(nil)
//var name:String?="Anusha"
//var anothername:String?=nil
//
//let rawRating:String?="Good"
//print(rawRating)//Optional("Good")
//
//if let text=rawRating{
//    print(text)
//}else{
//    print("no rating avaliable")
//}
//let fallback=rawRating ?? "no rating"
//
//print(fallback)


//Force Unwrapping (!)
//It tells Swift: "I am sure this Optional contains a value. Give me that value."
//var name:String?="Anusha"
//print(name!)

//guard let
//func printname(name:String?){
//    guard let actualname=name else{
//        print("name is missing")
//        return
//    }
//    print("Name:\(actualname)")
//}
//printname(name:"Anusha")


//structure
//A structure allows us to group related data and functions together into one unit.
//struct Student{
//    var name:String
//    var age:Int
//    var marks:Int
//}
//var student1=Student(name:"Anusha",age:22,marks:100)
//
//print(student1.name)
//print(student1.age)
//print(student1.marks)
//
////modifying properties

//student1.marks=99
//print(student1.marks)

//methods inside structure
//struct Student{
//    var name:String
//    var marks:Int
//
//    func result()->String{
//        if marks>=40{
//            return "pass"
//        }else{
//            return "Fail"
//        }
//    }
//}
//
//var student1=Student(name:"Anusha",marks:67)
//print(student1.result())



//Structures are Value Types.
//struct Progress{
//    var pages=0
//}
//var first=Progress()
//var second=first
//
//second.pages=10
//
//print(first.pages)//0
//print(second.pages)//10


//Classes
//class Student{
//    var name:String
//    var marks:Int
//
//    init(name:String,marks:Int){
//        self.name=name
//        self.marks=marks
//    }
//}
//var student1=Student(name:"anu",marks:90)
//
//print(student1.name)
//print(student1.marks)

//Classes are Reference Types.
//class Session {
//    var pages = 0
//}
//
//var a = Session()
//
//var b = a
//
//b.pages = 10
//
//print(a.pages)//10
//print(b.pages)//10


//DAY ----- 02

//struct Counter{
//    var value=0
//}
//var first=Counter()
//var second=first
//second.value=7
//print(first.value==second.value)


//class Box{
//    var value=0
//}
//
//var first=Box()
//var second=first
//second.value=7
//print(second.value==first.value)


//

//let add:(Int,Int)->Int={
//    a,b in return a+b
//}
//
//print(add(4,6))

//task 1
//let add:([Int])->Int={
//    numbers in
//
//    var total=0
//
//    for num in numbers{
//        total+=num
//    }
//    return total
//}
//print(add([4,5,6]))

//task 2
//let checkEven:(Int)->Bool={
//    number in
//
//    if number%2==0{
//        return true
//    }
//    else{
//        return false
//    }
//}
//print(checkEven(10))
//print(checkEven(9))

//4.2
//let numbers = [1, 2, 3, 4, 5, 6]
//
//// MAP
//let doubled = numbers.map { number in
//    number * 2
//}
//
//// FILTER
//let evens = numbers.filter {
//    $0.isMultiple(of: 2)
//}
//
//// REDUCE
//let total = numbers.reduce(0) { partial, value in
//    partial + value
//}
//
////
//print(doubled)
//print(evens)
//print(total)





// TRAILING and escaping CLOSURE

//func calculate(
//    _ a: Int,
//    _ b: Int,
//    using operation: (Int, Int) -> Int
//) -> Int {
//    operation(a, b)
//}
//
//let product = calculate(6, 7) {
//    $0 * $1
//}
//
//print(product) // 42
//
//
//
//var savedCompletion: (() -> Void)?
//
//func register(completion: @escaping () -> Void) {
//    savedCompletion = completion
//}
//
//register {
//    print("This runs later")
//}
//
//savedCompletion?()
//



//class ScreenController {
//
//    var onFinish: (() -> Void)?
//
//    func configure() {
//        onFinish = { [weak self] in
//            self?.finish()
//        }
//    }
//
//    func finish() {
//        print("Finished")
//    }
//}



//Extension
//import Foundation
//extension String{
//    var trimmed:String{
//        trimmingCharacters(in: .whitespacesAndNewlines)
//    }
//    
//    var isBlank:Bool{
//        trimmed.isEmpty
//    }
//}
//
//let message="   Swift is fun   "
//print(message.trimmed)
//print("   ".isBlank)


// Extending Int and Array

//extension Int {
//    var isEven: Bool { self % 2 == 0 }
//
//    func squared() -> Int {
//        self * self
//    }
//}
//
//print(8.isEven)       // true
//print(5.squared())    // 25
//
//
//extension Array where Element == Int {
//    var total: Int {
//        reduce(0, +)
//    }
//}
//
//print([2, 4, 6].total) // 12


// Define and throw a custom error- 6.1
//enum BankError: Error {
//    case invalidAmount
//    case insufficientFunds
//}
//
//struct Wallet {
//
//    var balance: Double
//
//    mutating func withdraw(_ amount: Double) throws {
//
//        guard amount > 0 else {
//            throw BankError.invalidAmount
//        }
//
//        guard amount <= balance else {
//            throw BankError.insufficientFunds
//        }
//
//        balance -= amount
//    }
//}
//
//var wallet = Wallet(balance: 1000)
//
//do {
//    try wallet.withdraw(300)
//    print("Remaining: \(wallet.balance)")
//
//} catch BankError.invalidAmount {
//    print("Enter an amount greater than zero")
//
//} catch BankError.insufficientFunds {
//    print("Not enough balance")
//
//} catch {
//    print("Unexpected error: \(error)")
//}


//6.2
//import Foundation
//func parseAge(_ text: String) throws -> Int {
//    guard let age = Int(text), age >= 0 else {
//        throw NSError(domain: "Age", code: 1)
//    }
//    return age
//}
//
//let maybeAge = try? parseAge("twenty")
//print(maybeAge)


//7.1
//class FileSession {
//    let filename: String
//
//    init(filename: String) {
//        self.filename = filename
//        print("Opened \(filename)")
//    }
//
//    deinit {
//        print("Closed \(filename)")
//    }
//}
//
//var session: FileSession? = FileSession(filename: "notes.txt")
//session = nil



//7.2
//class Person {
//    var apartment: Apartment?
//}
//
//class Apartment {
//    weak var tenant: Person?
//}
//
//var person: Person? = Person()
//var apartment: Apartment? = Apartment()
//
//person?.apartment = apartment
//apartment?.tenant = person
//
//person = nil
//apartment = nil


//copy on write - 8
//var firstNames = ["Ava", "Noah"]
//var secondNames = firstNames
//
//secondNames.append("Mia")
//
//print(firstNames)
//print(secondNames)


//a let class reference
//class Profile {
//    var city: String
//
//    init(city: String) {
//        self.city = city
//    }
//}
//
//let profile = Profile(city: "Pune")
//profile.city = "Bengaluru"


//DAY -03

//functinal +OOP language

// closure
//let numbers=[3,-1,5,2]
//func closureSortDesc(first:Int,second:Int)->Bool{return first>second}
//let sortedArray=numbers.sorted(by:closureSortDesc) // 1st option


// let sortedArray=numbers.sorted(by:{first,second in return first>second}) // second

//print(sortedArray)
//
//let array2=[4,-5,2,42]
//let sortedArray2=numbers.sorted(by:{$0>$1})
//
//print(sortedArray2) //option 3
//
//let multiplied=sortedArray2.map({$0*2})
//print(multiplied)

//function
//func sum(_ name:String, age:Int=10)->(firstName:String,age1:Int){
//    return(name,age)
//}
//let result=sum(name:"anusha")
//print(result)


//struct Student{
//    var name:String
//    var marks:Int
//}
//let students=[Student(name:"anusha",marks:99),Student(name:"anuradha",marks:98),Student(name:"anagha",marks:100)]
//
//let sortedStudents=students.sorted(by:{$0.marks<$1.marks})
//print(students)
//print("sorted student:")
//print(sortedStudents)


//for i in 1...5{
//    for j in  1...i{
//        print("*",terminator: " ")
//    }
//    print()
//}

//
//var names:[String]=["Amit","Rahul","Priyanka"]//mutable
//names.append("Ram")
//names.insert("Pariwesh",at:3)
//names[1]="rahim"
//print(names)
//
////names.remove(at:2)
//print(names)
//
//for name in names{
//    print(name.count)
//}

//set
//var numbers:Set<Int>=[1,4,5,6,7,4]
//
////add new ele
//numbers.insert(34)
////remove an ele
//
//let result=numbers.remove(4)
//print(result!)
//print(numbers)
//print(numbers.contains(4))


//dICTONARY-> MAPS
//var students=["rahul":84,"ram":67]
//print(students)
//print(students["rahul"]!)
////add new ele
//students["priyanka"]=88
//print(students)
//students.removeValue(forKey: "priyanka")
//print(students)
//
//struct Subject{
//    var name:String
//    var marks:Int
//}
//
//var students:[[Subject]]=[
//    [Subject(name:"Math",marks:90),
//     Subject(name:"Physics",marks:80),
//     Subject(name:"Chemistry",marks:99)],
//  
//]
//print(students)


//struct Student{
//    var name:String
//    var subjects:[String:Int]
//}
//
//let student1=Student(name: "Anusha", subjects: ["maths":94,"physiscs":96,"chemistry":98])
//
//let student2=Student(name: "Manu", subjects: ["maths":96,"physiscs":86,"chemistry":98])
//func calculateTotal(_ students: [Student]) -> [String: Int] {
//
//    var result: [String: Int] = [:]
//
//    for student in students {
//        let total = student.subjects.values.reduce(0, +)
//        result[student.name] = total
//    }
//
//    return result
//}
//let students = [student1, student2]
//
//let totalMarks = calculateTotal(students)
//
//print(totalMarks)


//
//class Animal{
//    func speak(){
//        print(".....")
//    }
//}
//
//class Dog:Animal{
//    override func speak(){
//        print("woof")
//    }
//}
//
//let animal:Animal=Dog()

runBankingApp()
