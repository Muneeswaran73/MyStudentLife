//
//  TaskFormView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData

struct TaskFormView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = TaskViewModel()
    @Query(sort: [SortDescriptor(\SubjectItem.name, order: .forward)]) private var subjects: [SubjectItem]
    @AppStorage("userEmail") private var userEmail: String = ""
    var taskToEdit: TaskItem?
    
    init(taskToEdit: TaskItem? = nil) {
        self.taskToEdit = taskToEdit
        _vm = StateObject(wrappedValue: TaskViewModel())
    }
    
    
    var body: some View {
        ScrollView{
            VStack(alignment: .leading, spacing: 20){
                    Text("Title")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Task Title", text:  $vm.title)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    Text("Details")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Task description", text:  $vm.details)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    
                    Text("Subject")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    
                    
                    Menu{
                        ForEach(subjects, id: \.self){
                            s in
                            Button{
                                vm.subject = s.name
                            }
                            label:{
                                Text(s.name)
                                    .foregroundColor(.black)
                            }
                        }
                    }
                    label:{
                        HStack{
                            Text(vm.subject.isEmpty ? "Select subject" : vm.subject)
                                .foregroundColor(vm.subject.isEmpty ? .gray : .black)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    }
                    
                    
                    Text("Type (Optional")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    Menu{
                        ForEach(vm.types, id: \.self){
                            t in
                            Button{
                                vm.type = t
                            }
                            label:{
                                Text(t)
                                    .foregroundColor(.black)
                            }
                        }
                    }
                    label:{
                        HStack{
                            Text(vm.type.isEmpty ? "Select type" : vm.type)
                                .foregroundColor(vm.type.isEmpty ? .gray : .black)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    }
                    
                    HStack(alignment: .top, spacing: 16){
                        VStack(alignment:  .leading){
                            Text("Due Date")
                                .font(.headline)
                                .foregroundColor(Color("PrimaryColor"))
                            DatePicker(" ", selection:  $vm.dueDate, displayedComponents:  .date)
                                .labelsHidden()
                                .padding(3)
                                .background(Color("BackgroundColor").opacity(0.2))
                                .cornerRadius(8)
                                .tint(.black)
                        }
                        Spacer()
                        VStack{
                            Text("Time")
                                .font(.headline)
                                .foregroundColor(Color("PrimaryColor"))
                            DatePicker(" ", selection:  $vm.time, displayedComponents:  .hourAndMinute)
                                .labelsHidden()
                                .padding(3)
                                .background(Color("BackgroundColor").opacity(0.2))
                                .cornerRadius(8)
                                .tint(.black)
                            
                        }
                        
                    }
                    
                }
            
            
            
            HStack(spacing:  15){
                Button("Cancel"){
                    dismiss()
                }
                .foregroundColor(Color("PrimaryColor"))
                .frame(maxWidth:  .infinity)
                .padding(8)
                .background(Color("BackgroundColor").opacity( 0.7))
                .cornerRadius( 10)
                
                Button("Save Task"){
                    saveTask()
                    
                }
                .disabled(vm.title.trimmingCharacters(in:  .whitespaces).isEmpty)
                .bold()
                .foregroundColor(Color("BackgroundColor"))
                .frame(maxWidth:  .infinity)
                .padding(8)
                .opacity( vm.title.trimmingCharacters(in:  .whitespaces).isEmpty ? 0.6 : 1)
                .background(Color("PrimaryColor"))
                .cornerRadius( 10)
                
                
            }
            if taskToEdit != nil{
                HStack{
                    Spacer()
                    
                    Text("Delete")
                        .foregroundColor(.red)
                        .font(.headline)
                        .onTapGesture{
                            deleteTask()
                        }
                    
                    Spacer()
                }
            }
                 
            
        }
        .tint( .black)
        .navigationTitle(taskToEdit == nil ? "Add Task" : "Edit Task")
         
        .onAppear {
            if let task = taskToEdit {
                vm.title = task.title
                vm.details = task.details ?? ""
                vm.subject = task.subject
                vm.type = task.type ?? vm.types.first ?? ""
                vm.dueDate = task.dueDate
                vm.time = task.time ?? Date()
            }
        }
         
         
     }
    
    private func saveTask(){
        if let task = taskToEdit{
            task.title = vm.title
            task.details = vm.details
            task.subject = vm.subject
            task.type = vm.type
            task.dueDate = vm.dueDate
            task.time = vm.time
        }
        else{
            let newTask = TaskItem(
                title: vm.title,
                details: vm.details,
                subject: vm.subject,
                type: vm.type,
                dueDate: vm.dueDate,
                time: vm.time,
                ownerEmail: userEmail
            )
            context.insert(newTask)
        }
        try? context.save()
        dismiss()
             
    }
    
    func deleteTask(){
        guard let task = taskToEdit
        else{
            return
        }
        context.delete(task)
        try? context.save()
        
        dismiss()
    }
}
