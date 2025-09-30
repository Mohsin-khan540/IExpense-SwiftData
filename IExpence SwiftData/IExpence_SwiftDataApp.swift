//
//  IExpence_SwiftDataApp.swift
//  IExpence SwiftData
//
//  Created by Mohsin khan on 26/09/2025.
//

import SwiftUI
import SwiftData

@main
struct IExpence_SwiftDataApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.light)
        }
        .modelContainer(for : Expense.self)
    }
}
