//
//  CoreDataBootcampApp.swift
//  CoreDataBootcamp
//
//  Created by Shafakhat on 15/01/26.
//

import SwiftUI
import CoreData

@main
struct CoreDataBootcampApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
