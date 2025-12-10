//
//  ClassViewModel.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import Foundation
import SwiftData

@MainActor
class ClassViewModel: ObservableObject{
    
    @AppStorage("userEmail") private var userEmail: String = ""
    @Published var mode: String = "InPerson"
    @Published var className: String = ""
    @Published var room: String = ""
    @Published var building: String = ""
    @Published var teacher: String = ""
    @Published var subject: String = ""
    @Published var startDate: Date = Date()
    @Published var endDate: Date = Date()
    @Published var onlineURL: String = ""
    @Published var teacherEmail: String = ""
    
    
    
    func save(context: ModelContext){
        let item = ClassItem(mode:  mode,
                             className:  className,
                             room: room.isEmpty ? nil : room,
                             building: building.isEmpty ? nil : building,
                             teacher: teacher.isEmpty ? nil : teacher,
                             subject:  subject,
                             startDate:  startDate,
                             endDate:  endDate,
                             onlineURL:  onlineURL.isEmpty ? nil : onlineURL,
                             teacherEmail:  teacherEmail.isEmpty ? nil : teacherEmail,
                             ownerEmail: userEmail)
        context.insert( item)
        try? context.save()
    }
    
}
