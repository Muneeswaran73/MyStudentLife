//
//  VocationModel.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import Foundation
import SwiftData

@Model
class VacationItem{
    var id: UUID = UUID()
    var name: String
    var details: String? 
    var startDate: Date
    var endDate: Date
    var imageData: Data?
    var ownerEmail: String
    
    init(name: String, details: String? = nil, startDate: Date, endDate: Date, imageData: Data? = nil, ownerEmail: String) {
        self.name = name
        self.details = details
        self.startDate = startDate
        self.endDate = endDate
        self.imageData = imageData
        self.ownerEmail = ownerEmail
    }
}
