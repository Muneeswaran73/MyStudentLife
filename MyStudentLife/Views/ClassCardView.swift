//
//  ClassCardView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI

struct ClassCardView: View {
    @Environment(\.modelContext) private var context
    @State private var showEditForm = false
    let cls: ClassItem
    var body: some View {
        HStack{
            Text("📘")
                .font( .largeTitle)
                .frame(width:  60,height:  80)
                .background(Color("PrimaryColor"))
                .cornerRadius(12)
            
            VStack(alignment:  .leading){
                HStack{
                    Text(cls.className)
                        .font( .headline)
                        .foregroundColor(Color("PrimaryColor"))
                    Spacer()
                    Button("Edit"){
                        showEditForm = true
                    }
                    .font( .caption)
                    .foregroundColor(Color("PrimaryColor"))
                }
                     
                    Text(cls.subject)
                        .font( .subheadline)
                        .foregroundColor( .gray)
                    Text("\(shortDate(cls.startDate)) \(timeRange(start: cls.startDate, end: cls.endDate))")
                        .font(.caption)
                        .foregroundColor( .gray)
                
            }
            
            .padding( .leading, 8)
            Spacer()
        }
        .padding()
        .background(Color("BackgroundColor").opacity(0.6))
        .cornerRadius(16)
        .shadow(color:  Color.black.opacity(0.06), radius: 8, x: 0, y: 6)
        .sheet(isPresented:  $showEditForm){
            ClassFormView(classToEdit: cls)
        }
    }
    
    func shortDate(_ d: Date) -> String{
        let df = DateFormatter()
        df.dateFormat = "dd, EEE MMM"
        return df.string(from: d)
    }
    
    func timeRange(start: Date, end: Date) -> String{
        let tf = DateFormatter()
        tf.dateFormat = "hh.mm a"
        return " \(tf.string(from:  start)) - \(tf.string(from:  end))"
    }
}

 
