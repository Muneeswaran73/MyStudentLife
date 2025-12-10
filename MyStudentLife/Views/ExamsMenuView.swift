//
//  ExamsMenuView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI
import SwiftData

struct ExamsMenuView: View {
    @Query(sort: \ExamItem.date, order:  .forward) private var entries: [ExamItem]

    @State private var selectedIndex: Int = 0
    var body: some View {
        
        ScrollView{
            Spacer()
            
            Picker("Select", selection:  $selectedIndex){
                Text("Current").tag(0)
                Text("Past").tag(1)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .tint(Color("PrimaryColor"))
            
            let now = Date()
            let filtered = selectedIndex == 0 ? entries.filter { $0.date >= now } : entries.filter { $0.date < now }
            
            
            if filtered.isEmpty{
                Text(selectedIndex == 0 ? "No upcoming exam." : "No past exams.")
                    .foregroundColor( .gray)
                    .padding(.top, 40)
            }
            else{
                LazyVStack(spacing:  12){
                    ForEach(filtered){
                        exam in
                        ExamCardView(exam:  exam )
                            .padding( .horizontal)
                    }
                }
                .padding( .top, 8)
            }
        }
         
        .background(Color("BackgroundColor").opacity(0.3))
        .navigationTitle("Exams")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.light, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color("BackgroundColor").opacity(0.3), for: .navigationBar)
            
    }
         
}


 
