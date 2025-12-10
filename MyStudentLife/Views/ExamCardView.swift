//
//  ExamCardView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI

struct ExamCardView: View {
    @Environment(\.modelContext) private var context
    @State private var showEditForm = false
    let exam: ExamItem
    var body: some View {
        HStack{
            Text("📝")
                .font(.largeTitle)
                .frame(width: 60,height:  80)
                .background(Color("PrimaryColor"))
                .cornerRadius(12)
        
        
            VStack(alignment:  .leading){
                HStack{
                    Text(exam.name)
                            .font(.headline)
                            .foregroundColor(Color("PrimaryColor"))
                    Spacer()
                    Button("Edit"){
                        showEditForm = true
                    }
                    .font( .caption)
                    .foregroundColor(Color("PrimaryColor"))
                }
               
                Text(exam.subject)
                    .font( .subheadline)
                    .foregroundColor( .gray)
                Text(dateString(exam.date, time: exam.time))
                    .font( .caption)
                    .foregroundColor(.gray)
                }
            .padding(.leading, 8)
            Spacer()
            
        }
        .padding()
        .background(Color("BackgroundColor").opacity(0.6))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.06), radius:  8, x: 0, y: 6)
        .sheet(isPresented:  $showEditForm){
            ExamFormView(examToEdit: exam)
        }
    }
         

    func dateString(_ date: Date, time: Date) -> String{
        let df = DateFormatter()
        df.dateFormat = "dd, EEE MMM hh:mm a"
        let cal = Calendar.current
        var comps = cal.dateComponents( [.year, .month, .day], from:  date)
        let tcomps = cal.dateComponents([.hour, .minute], from:  time)
        comps.hour = tcomps.hour
        comps.minute = tcomps.minute
        if let combined = cal.date(from:  comps){
            return df.string(from:  combined)
        }
        return df.string(from:  date)
    }
    
}


 
