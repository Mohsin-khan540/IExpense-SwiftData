//
//  ContentView.swift
//  IExpence SwiftData
//
//  Created by Mohsin khan on 26/09/2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort : \Expense.amount) var expenses : [Expense] = []
    @State private var showAddExpenseView = false
    var body: some View {
        NavigationStack{
            List{
                ForEach(expenses){expense in
                    HStack{
                        VStack{
                            Text("Expense Name :\(expense.ExpenseName)")
                            Text("type: \(expense.type)")
                        }
                        Spacer()
                        Text("Rs : \(expense.amount, format: .number.precision(.fractionLength(0...2)))")
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                        
                    }
                }
                .onDelete(perform: deleteExpense)
            }
            .navigationTitle("Expenses")
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing){
                    Button{
                        showAddExpenseView = true
                    }label: {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem(placement: .navigationBarLeading){
                    EditButton()
                }
            }
            .sheet(isPresented: $showAddExpenseView){
                AddExpense(expense: Expense(ExpenseName: "", amount: 0))
            }
        }
    }
    func deleteExpense(offsets : IndexSet){
        for offset in offsets{
            let expenseToDelete = expenses[offset]
            modelContext.delete(expenseToDelete)
        }
    }
}

#Preview {
    ContentView()
}
