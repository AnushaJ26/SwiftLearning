//
//  Bank_project.swift
//  SwiftLearning
//
//  Created by Apple on 11/12/26.
//


import Foundation

// 1. Custom banking errors

enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
    case minimumBalanceRequired
}

// 2. Protocol describing account behavior

protocol AccountOperations {
    func deposit(_ amount: Double) throws
    func withdraw(_ amount: Double) throws
    func displayDetails()
}

// 3. Account class

class BankAccount: AccountOperations {

    let accountNumber: Int
    let accountHolder: String
    let address: String
    let accountType: AccountType
    private(set) var balance: Double
    private(set) var transactions: [Transaction] = []

    init(accountNumber: Int, accountHolder: String,
         address: String, balance: Double,
         accountType: AccountType) {

        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.address = address
        self.balance = balance
        self.accountType = accountType
    }

    func deposit(_ amount: Double) throws {

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        balance += amount

        let transaction = Transaction(
            type: .DEPOSIT,
            amount: amount
        )

        transactions.append(transaction)
    }

    func withdraw(_ amount: Double) throws {

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        guard amount <= balance else {
            throw BankingError.insufficientBalance
        }

        balance -= amount

        let transaction = Transaction(
            type: .WITHDRAWAL,
            amount: amount
        )

        transactions.append(transaction)
    }

    func displayDetails() {

        print("--------------------------------")
        print("Account Number : \(accountNumber)")
        print("Account Holder : \(accountHolder)")
        print("Address        : \(address)")
        print("Balance        : \(balance.currency)")
        print("--------------------------------")
        print("Account Type : \(accountType.rawValue)")
    }
    
    func displayTransactionHistory() {

        guard !transactions.isEmpty else {
            print("No transactions available!")
            return
        }

        print("\n========== TRANSACTION HISTORY ==========")

        for transaction in transactions {

            print("--------------------------------")
            print("Transaction ID : \(transaction.id)")
            print("Type           : \(transaction.type.rawValue)")
            print("Amount         : \(transaction.amount.currency)")
            print("Date           : \(transaction.date)")
            print("--------------------------------")
        }
    }

    deinit {
        print("Account \(accountNumber) released from memory")
    }
}
// Savings Account
// Savings Account
class SavingsAccount: BankAccount {

    let minimumBalance: Double = 1000

    init(accountNumber: Int, accountHolder: String,
         address: String, balance: Double) {

        super.init(
            accountNumber: accountNumber,
            accountHolder: accountHolder,
            address: address,
            balance: balance,
            accountType: .SAVING
        )
    }

    // withdrawal method
    override func withdraw(_ amount: Double) throws {

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        guard balance - amount >= minimumBalance else {
            throw BankingError.minimumBalanceRequired
        }

        try super.withdraw(amount)
    }
}

// Current Account
class CurrentAccount: BankAccount {

    init(accountNumber: Int, accountHolder: String,
         address: String, balance: Double) {

        super.init(
            accountNumber: accountNumber,
            accountHolder: accountHolder,
            address: address,
            balance: balance,
            accountType: .CURRENT
        )
    }
}

// 4. Extension for currency formatting

extension Double {

    var currency: String {
        String(format: "₹%.2f", self)
    }
}

// 5. Account manager

class AccountManager {

    private var accounts: [Int: BankAccount] = [:]

    func createAccount(name: String, accountNumber: Int,
                       address: String, initialDeposit: Double,
                       accountType: AccountType) throws {

        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }

        guard initialDeposit >= 0 else {
            throw BankingError.invalidAmount
        }

        let account: BankAccount

        switch accountType {

        case .SAVING:
            account = SavingsAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                address: address,
                balance: initialDeposit
            )

        case .CURRENT:
            account = CurrentAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                address: address,
                balance: initialDeposit
            )
        }

        accounts[accountNumber] = account

        print("Account created successfully!")
    }

    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }

    func depositMoney(accountNumber: Int, amount: Double) throws {

        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.deposit(amount)

        print("Deposit successful! New balance: \(account.balance.currency)")
    }

    func withdrawMoney(accountNumber: Int, amount: Double) throws {

        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.withdraw(amount)

        print("Withdrawal successful! Remaining balance: \(account.balance.currency)")
    }

    func transferMoney(from senderNumber: Int, to receiverNumber: Int,
                       amount: Double) throws {

        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }

        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        guard sender.balance >= amount else {
            throw BankingError.insufficientBalance
        }

        // Validate before changing either account.

        try sender.withdraw(amount)
        try receiver.deposit(amount)

        print("Transfer successful!")
    }

    func displayAccount(_ accountNumber: Int) {

        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }

        account.displayDetails()
    }
    
    func displayTransactionHistory(_ accountNumber: Int) {

        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }

        account.displayTransactionHistory()
    }

    func displayAllAccounts() {

        guard !accounts.isEmpty else {
            print("No accounts available")
            return
        }

        print("\nACCOUNT NUMBER | NAME | ADDRESS | BALANCE")

        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber
        }) {

            print("\(account.accountNumber) | \(account.accountHolder) | \(account.address) | \(account.balance.currency)")
        }
    }
}

// 6. Closure-based transaction wrapper

func performTransaction(
    operation: () throws -> Void,
    completion: (Bool) -> Void
) {

    do {
        try operation()
        completion(true)

    } catch {
        printError(error)
        completion(false)
    }
}

// 7. Convert errors into readable messages

func printError(_ error: Error) {

    switch error {

    case BankingError.accountNotFound:
        print("Error: Account not found!")

    case BankingError.invalidAmount:
        print("Error: Invalid amount!")

    case BankingError.insufficientBalance:
        print("Error: Insufficient balance!")

    case BankingError.accountAlreadyExists:
        print("Error: Account already exists!")

    case BankingError.sameAccountTransfer:
        print("Error: Cannot transfer to the same account!")
        
    case BankingError.minimumBalanceRequired:
        print("Error: Minimum balance of 1000 must be maintained!")

    default:
        print("Unexpected error!")
    }
}

// 8. Main menu

func runBankingApp() {

    let bank = AccountManager()

    var isRunning = true

    while isRunning {

        print("""

        ===== BANKING MANAGEMENT SYSTEM =====

        1. Create Account
        2. Display Account
        3. Deposit Money
        4. Withdraw Money
        5. Transfer Money
        6. Display All Accounts
        7. Display Transaction History
        8. Exit

        """)

        print("Enter your choice:")

        guard let choice = readLine(),
              let option = Int(choice) else {

            print("Invalid menu choice!")
            continue
        }

        switch option {

        case 1:

            print("Enter account holder name:")
            guard let name = readLine(), !name.trimmingCharacters(in: .whitespaces).isEmpty else {
                print("Invalid name!")
                continue
            }

            print("Enter account number:")
            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter address:")
            guard let address = readLine(), !address.trimmingCharacters(in: .whitespaces).isEmpty else {
                print("Invalid address!")
                continue
            }

            print("Enter initial deposit:")
            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }
            print("Select Account Type:")
            print("1. Savings Account")
            print("2. Current Account")

            guard let typeChoice = Int(readLine() ?? "") else {
                print("Invalid account type!")
                continue
            }

            let accountType: AccountType

            switch typeChoice {
            case 1:
                accountType = .SAVING
            case 2:
                accountType = .CURRENT
            default:
                print("Invalid account type!")
                continue
            }

            performTransaction(operation: {

                try bank.createAccount(
                    name: name,
                    accountNumber: number,
                    address: address,
                    initialDeposit: amount,
                    accountType: accountType
                )

            }, completion: { success in

                if success {
                    print("Welcome, \(name)!")
                }
            })

        case 2:

            print("Enter account number:")

            if let number = Int(readLine() ?? "") {
                bank.displayAccount(number)
            } else {
                print("Invalid account number!")
            }

        case 3:

            print("Enter account number:")

            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter deposit amount:")

            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }

            performTransaction(operation: {

                try bank.depositMoney(
                    accountNumber: number,
                    amount: amount
                )

            }, completion: { success in

                if success {
                    print("Transaction completed.")
                }
            })

        case 4:

            print("Enter account number:")

            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter withdrawal amount:")

            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }

            performTransaction(operation: {

                try bank.withdrawMoney(
                    accountNumber: number,
                    amount: amount
                )

            }, completion: { success in

                if success {
                    print("Transaction completed.")
                }
            })

        case 5:

            print("Enter sender account number:")

            guard let sender = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter receiver account number:")

            guard let receiver = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            print("Enter transfer amount:")

            guard let amount = Double(readLine() ?? "") else {
                print("Invalid amount!")
                continue
            }

            performTransaction(operation: {

                try bank.transferMoney(
                    from: sender,
                    to: receiver,
                    amount: amount
                )

            }, completion: { success in

                if success {
                    print("Money transferred successfully!")
                }
            })

        case 6:

            bank.displayAllAccounts()

        case 7:

            print("Enter account number:")

            guard let number = Int(readLine() ?? "") else {
                print("Invalid account number!")
                continue
            }

            bank.displayTransactionHistory(number)

        case 8:

            isRunning = false

            print("Thank you for using our banking application!")

        default:

            print("Invalid choice!")
        }
    }
}
