//
//  ContentView.swift
//  ToDo
//
//  Created by Pranish Poudel on 13/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var showTextField: Bool = false
    @State private var tasks: [String] = []
    @State private var newTask = ""
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.blue.ignoresSafeArea()
                
                VStack{
                    
                    List{
                        ForEach(tasks, id: \.self){
                            task in Text(task)
                        }
                        .onDelete{
                            indexSet in tasks.remove(atOffsets: indexSet)
                        }
                        
                        .listRowBackground(Color.white)
                    }
                    .listStyle(.plain)
                    .foregroundStyle(.black)
                    .font(.title)
                    
                    
                    
                    
                    
                    if showTextField{
                        HStack{
                            TextField("Enter a task:" , text: $newTask)
                                .font(.title)
                            
                            Button("Add"){
                                if !newTask.isEmpty{
                                    tasks.append(newTask)
                                    newTask = ""
                                    showTextField = false
                                }
                            }
                            .font(.title)
                            .padding()
                            .foregroundStyle(.black)
                            .background(.white)
                            .clipShape(Capsule())
                        }
                        
                    }
                    
                    Spacer()
                    HStack{
                        Spacer()
                        
                        Button{
                            showTextField.toggle()
                        }label: {
                            Image(systemName: "plus")
                        }
                        .font(.largeTitle)
                        .padding()
                        .background(Color.white)
                        .clipShape(Capsule())
                        .frame(width: 100 , height: 50)
                        
                        
                        
                    }
                }
            }
            
            .navigationTitle("To Do List")
        }
        
    }
}

#Preview {
    ContentView()
}
