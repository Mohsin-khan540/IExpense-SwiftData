//
//  AddExpense.swift
//  IExpence SwiftData
//
//  Created by Mohsin khan on 28/09/2025.
//

import SwiftUI
import SwiftData

struct AddExpense: View {
    @Bindable var expense: Expense
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelcontext
    var body: some View {
        NavigationStack{
            Form{
                TextField("Expense Name" , text: $expense.ExpenseName)
                Picker("Select type" , selection: $expense.type){
                    ForEach(expense.types , id: \.self){
                        Text("\($0)")
                    }
                }
                TextField("Amount" , value: $expense.amount , format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
            }
            .navigationTitle("Add Expense")
            .toolbar{
                Button("Save"){
                    modelcontext.insert(expense)
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    AddExpense(expense : Expense(ExpenseName: "Tea", amount: 120))
        .modelContainer(for : Expense.self)
}
