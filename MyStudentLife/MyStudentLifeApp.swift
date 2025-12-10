//
//  MyStudentLifeApp.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData

@main
struct MyStudentLifeApp: App {
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @AppStorage("userName") private var userName: String = ""
    @AppStorage("userEmail") private var userEmail: String = ""
    
    var body: some Scene {
        WindowGroup {
            Group {
                if userName.isEmpty || userEmail.isEmpty {
                    LoginView()
                }
                else{
                    MainTabView()
                }
            }
             .modelContainer(for: [TaskItem.self, ClassItem.self, ExamItem.self, VacationItem.self, SubjectItem.self])
             .preferredColorScheme(isDarkMode ? .dark : .light)
        
             
                 
        }
         
    }
}
