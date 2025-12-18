//
//  ContentView.swift
//  ToDoMe
//
//  Created by Николай Воробьев on 25.11.2025.
//

import SwiftUI

struct ContentView: View {
    @State var tasks: [String] = []
    @State var taskName: String = ""
    func addTask() {
        tasks.append(taskName)              //Добавление задачи
        taskName = ""                       //Очищение строки после добавления задачи
    }
    var body: some View {
        VStack {
            VStack {
                
                Text("Список задач")
                    .font(.title)
                List(tasks, id: \.self) {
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
