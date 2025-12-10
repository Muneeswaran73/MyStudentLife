//
//  ExamViewModel.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData
import Foundation

@MainActor
class ExamViewModel: ObservableObject{
    
    @AppStorage("userEmail") private var userEmail: String = ""

    @Published var name:String = ""
    @Published var subject: String = ""
    @Published var mode: String = "InPerson"
    @Published var seat : String = ""
    @Published var room : String = ""
    @Published var onlineURL: String = ""
    @Published var date: Date = Date()
    @Published var time: Date = Date()
    @Published var duration: String = ""

 
    func save(context: ModelContext){
        let durationInt = Int(duration)
        let item = ExamItem(name:  name,
                            subject:  subject,
                            mode:  mode,
                            seat:  seat.isEmpty ? nil : seat,
                            room:  room.isEmpty ? nil: room,
                            onlineURL: onlineURL.isEmpty ? nil : onlineURL,
                            date:  date,
                            time:  time,
                            durationMinutes: Int(duration),
                            ownerEmail: userEmail
                            
        )
        context.insert( item)
        try? context.save()
        
    }
    
}
