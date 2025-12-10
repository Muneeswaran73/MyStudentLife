//
//  VocationViewModel.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import Foundation
import SwiftData

@MainActor
class VacationViewModel: ObservableObject{
    @AppStorage("userEmail") private var userEmail: String = ""
    @Published var name: String = ""
    @Published var details: String = ""
    @Published var startDate: Date = Date()
    @Published var endDate: Date = Date()
    @Published var imageData: Data?
    
 
    
    func save(context: ModelContext){
        let item = VacationItem(name:  name, details:  details, startDate:  startDate, endDate:  endDate, imageData:  imageData, ownerEmail: userEmail)
        
        context.insert( item)
        try? context.save()
    }
    
}
