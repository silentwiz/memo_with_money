//
//  memoWithMoneyApp.swift
//  memoWithMoney
//
//  Created by Juwon Hyun on 2025/12/12.
//

import SwiftUI
import SwiftData

@main
struct memoWithMoneyApp: App {
    @StateObject private var colorManager = ColorManager()
    
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
            Memo.self,
        ])
        
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    

    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
        .modelContainer(sharedModelContainer)
        .environmentObject(colorManager)
    }
}
