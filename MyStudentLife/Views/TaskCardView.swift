//
//  TaskCardView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI

struct TaskCardView: View {
    @Environment(\.modelContext) private var context
    let task: TaskItem
    @State private var showEditForm = false
    var body: some View {
        HStack{
            Text("✅")
                .font(.largeTitle)
                .frame(width: 60,height:  80)
                .background(Color("PrimaryColor"))
                .cornerRadius(12)
            VStack(alignment:  .leading){
                HStack{
                    Text(task.title)
                        .font( .headline)
                        .foregroundColor(Color("PrimaryColor"))
                    Spacer()
                    Button("Edit"){
                        showEditForm = true
                    }
                    .font( .caption)
                    .foregroundColor(Color("PrimaryColor"))
                }
            
            
            if let d = task.details, !d.isEmpty{
                Text(d)
                    .font(.subheadline)
                    .foregroundColor( .gray)
                
            }
            Text(dateString( task.dueDate, time:  task.time))
                .font( .caption)
                .foregroundColor(.gray)
           }
           
            .padding( .leading, 8)
            Spacer()
        }
        .padding()
        .background(Color("BackgroundColor").opacity(0.6))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.06), radius:  8, x: 0, y: 6)
        .sheet(isPresented:  $showEditForm){
            TaskFormView(taskToEdit: task)
        }
    }
    
    func dateString(_ date: Date, time: Date?) -> String{
        let df = DateFormatter()
        df.dateFormat = "dd, EEE MMM hh:mm a"
        if let t = time{
            let cal = Calendar.current
            var comps = cal.dateComponents( [.year, .month, .day], from:  date)
            let tcomps = cal.dateComponents([.hour, .minute], from:  t)
            comps.hour = tcomps.hour
            comps.minute = tcomps.minute
            if let combined = cal.date(from:  comps){
                return df.string(from:  combined)
            }
        }
        return df.string(from:  date)
    }
    private func deleteTask(_ task: TaskItem) {
        do {
            context.delete(task)
            try context.save()
        } catch {
            print("Failed to delete task: \(error.localizedDescription)")
        }
    }

}

 
