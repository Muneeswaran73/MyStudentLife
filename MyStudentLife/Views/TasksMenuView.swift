//
//  TasksMenuView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI
import SwiftData

struct TasksMenuView: View {
    @Query(sort: \TaskItem.dueDate, order: .forward) private var entries: [TaskItem]
    @Environment(\.modelContext) private var context
    @State private var selectedIndex: Int = 0
    
    var body: some View {
        ScrollView{
            Spacer()
            Picker("Select",selection:  $selectedIndex){
                Text("Current").tag(0)
                Text("Past").tag(1)
                Text("OverDue").tag(2)
            }
            .pickerStyle( .segmented)
            .padding(.horizontal)
            .tint(Color("PrimaryColor"))
            
            let now = Date()
            let filtered = entries.filter{
                task in
                
                switch selectedIndex{
                case 0:
                    return task.dueDate >= now
                case 1:
                    let daysPast = Calendar.current.dateComponents([.day], from: task.dueDate, to: now).day ?? 0
                    return task.dueDate < now && daysPast <= 3
                case 2:
                    let daysPast = Calendar.current.dateComponents([.day], from: task.dueDate, to: now).day ?? 0
                    return daysPast > 3
                default:
                    return true
                }
            }
            
            if filtered.isEmpty{
                Text(selectedIndex == 0 ? "No current Tasks." :  selectedIndex == 1 ? "No past tasks." : "No Dues.")
                    .foregroundColor( .gray)
                    .padding(.top, 40)
                    
            }
            else{
                LazyVStack(spacing:  12){
                    ForEach(filtered){
                        e in
                        TaskCardView(task: e)
                            .padding(.horizontal)
                    }
                }
                .padding( .top, 8)
            }
            
        }
        .background(Color("BackgroundColor").opacity(0.3))
        .navigationTitle("Tasks")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.light, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color("BackgroundColor").opacity(0.3), for: .navigationBar)
        
    }
}


 
