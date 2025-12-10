//
//  ExamModel.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import Foundation
import SwiftData

@Model
class ExamItem{
    var id: UUID =  UUID()
    var name: String
    var subject: String
    var mode: String
    var seat: String?
    var room: String?
    var onlineURL: String?
    var date: Date
    var time: Date
    var durationMinutes: Int?
    var ownerEmail: String
    
    init(name: String, subject: String, mode: String, seat: String? = nil, room: String? = nil, onlineURL: String? = nil, date: Date, time: Date, durationMinutes: Int? = nil, ownerEmail: String) {
        self.name = name
        self.subject = subject
        self.mode = mode
        self.seat = seat
        self.room = room
        self.onlineURL = onlineURL
        self.date = date
        self.time = time
        self.durationMinutes = durationMinutes
        self.ownerEmail = ownerEmail
    }
}
 
