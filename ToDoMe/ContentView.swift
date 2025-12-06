//
//  ContentView.swift
//  ToDoMe
//
//  Created by Николай Воробьев on 25.11.2025.
//

import SwiftUI

struct ContentView: View {
    
    @State var items: [String] = []
    @State var taskName: String = ""

    func addTask() {
        items.append(taskName)
    }
    
    var body: some View {
        
        
        
        VStack {
            VStack {
                
                Text("Список задач")
                    .font(.title)
                List(items, id: \.self) {
                    Text($0)
                }
                }
            }
        Spacer()
            HStack {
                TextField("Название задачи", text: $taskName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button(" + ") {
                    addTask()
            }
                .buttonStyle(.bordered)
        }
        .padding()
        
        }
}

#Preview {
    ContentView()
}
