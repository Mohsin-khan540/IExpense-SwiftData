//
//  Expense.swift
//  IExpence SwiftData
//
//  Created by Mohsin khan on 28/09/2025.
//

import Foundation
import SwiftData

@Model
class Expense{
    var ExpenseName : String
    var type = "Buisness"
    var types = ["Buisness","Personal","Other"]
    var amount : Double
    
    init(ExpenseName:String,amount:Double){
        self.ExpenseName = ExpenseName
        self.amount = amount
    }
}
