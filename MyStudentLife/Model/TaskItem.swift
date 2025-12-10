//
//  ClassModel.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData
import Foundation

@Model
class TaskItem{
    var id: UUID = UUID()
    var title: String
    var details: String?
    var subject: String
    var type: String
    var dueDate: Date
    var time: Date?
    var isCompleted: Bool = false
    var ownerEmail: String
    
    init(title: String, details: String? = nil, subject: String, type: String, dueDate: Date, time: Date? = nil, isCompleted: Bool = false, ownerEmail: String) {
        self.title = title
        self.details = details
        self.subject = subject
        self.type = type
        self.dueDate = dueDate
        self.time = time
        self.isCompleted = isCompleted
        self.ownerEmail = ownerEmail
    }
}
 
