//
//  StudentItem.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData
import Foundation

@Model
class ClassItem{
    var id: UUID = UUID()
    var mode: String
    var className: String
    var room: String?
    var building: String?
    var teacher: String?
    var subject: String
    var startDate: Date
    var endDate: Date
    var onlineURL: String?
    var teacherEmail: String?
    var ownerEmail: String
    
    init(mode: String, className: String, room: String? = nil, building: String? = nil, teacher: String? = nil, subject: String, startDate: Date, endDate: Date, onlineURL: String? = nil, teacherEmail: String? = nil, ownerEmail: String) {
        self.mode = mode
        self.className = className
        self.room = room
        self.building = building
        self.teacher = teacher
        self.subject = subject
        self.startDate = startDate
        self.endDate = endDate
        self.onlineURL = onlineURL
        self.teacherEmail = teacherEmail
        self.ownerEmail = ownerEmail
    }
    
    
}

