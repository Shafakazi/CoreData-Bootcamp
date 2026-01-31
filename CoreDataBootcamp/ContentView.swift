//
//  ContentView.swift
//  CoreDataBootcamp
//
//  Created by Shafakhat on 15/01/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext

    @FetchRequest(entity: FruitEntity.entity(), sortDescriptors: [NSSortDescriptor(keyPath: \FruitEntity.name, ascending: true)])
    
    var fruits: FetchedResults<FruitEntity>
    @State var textFieldText: String = ""

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                TextField("Add the fruithere..", text: $textFieldText)
                    .font(.headline)
                    .padding(.leading)
                // .background(Color.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .background(Color.white)
                    .cornerRadius(10)
                    .padding(.horizontal)
                Button(action: {
                    addItem()
                }
                       ,label: {
                    Text("Submit")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(Color.blue)
                        .cornerRadius(10)
                
                })
                .padding(.horizontal)
                
                List {
                    ForEach(fruits) { fruit in
                        //NavigationLink {
                            Text(fruit.name ?? "")
                            .onTapGesture {
                                updateItem(fruit: fruit)
                            }
                        }
                        .onDelete(perform: deleteItems)
                    }
                    .listStyle(PlainListStyle())
                }
                    .navigationTitle("Fruits ")
                    
                    
                }
            }
        

    private func addItem() {
        withAnimation {
            let newFruit = FruitEntity(context: viewContext)
            newFruit.name = textFieldText
            saveItems()
            textFieldText = ""

        }
    }

    private func updateItem(fruit: FruitEntity) {
        withAnimation{
            let currentName = fruit.name ?? ""
            let newName = currentName + "!"
            fruit.name = newName
            
            
            saveItems()
        }
    }
        private func deleteItems(offsets: IndexSet) {
            withAnimation {
              guard let index = offsets.first else { return }
                let fruitEntity = fruits[index]
                viewContext.delete(fruitEntity)
                
                saveItems()
                //offsets.map { items[$0] }.forEach(viewContext.delete)
            }
        }
            
            private func saveItems() {
                do {
                    try viewContext.save()
                } catch {
                    // Replace this implementation with code to handle the error appropriately.
                    // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                    let nsError = error as NSError
                    fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
                }
            }
            
        }
#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
