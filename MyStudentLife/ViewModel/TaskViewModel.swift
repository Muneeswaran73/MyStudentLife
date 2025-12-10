//
//  TaskViewModel.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import Foundation
import SwiftData

@MainActor
class TaskViewModel: ObservableObject{
    
    @AppStorage("userEmail") private var userEmail: String = ""
    @Published var title: String = ""
    @Published var details: String = ""
    @Published var subject: String = ""
    @Published var type: String = ""
    @Published var dueDate: Date = Date()
    @Published var time: Date = Date()
    
  
   
    let types = ["Assignment","Essay","Reading","Writing"]
    
    func save(context: ModelContext){
        let item = TaskItem(title:  title,
                            details: details.isEmpty ? nil : details,
                            subject: subject.isEmpty ? "General" : subject,
                            type: type.isEmpty ? "Task" : type,
                            dueDate:  dueDate,
                            time:  time,
                            ownerEmail: userEmail)
        
        context.insert( item)
        try? context.save()
    }
    
}
 

 
