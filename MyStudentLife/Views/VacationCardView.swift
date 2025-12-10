//
//  VacationCardView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI

struct VacationCardView: View {
    @Environment(\.modelContext) private var context
    let vac: VacationItem
    @State private var showEditForm = false
    var body: some View {
        HStack{
            Text("🏖️")
                .font(.largeTitle)
                .frame(width: 60,height:  80)
                .background(Color("PrimaryColor"))
                .cornerRadius(12)
            VStack(alignment:  .leading){
                HStack{
                    Text(vac.name)
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    Spacer()
                    
                }
                
                if let d = vac.details {
                    Text(d).font( .subheadline).foregroundColor( .gray)
                }
                Text("\(shortDate(vac.startDate)) - \(shortDate(vac.endDate))")
                    .font( .caption)
                    .foregroundColor( .gray)
              
            }
            .padding( .leading,8)
            
            Spacer()
            VStack{
                Button("Edit"){
                    showEditForm = true
                }
                .font( .caption)
                .foregroundColor(Color("PrimaryColor"))
                if let data = vac.imageData, let ui = UIImage(data:  data){
                    Image(uiImage:  ui)
                            .resizable()
                            .frame(width:  72,height: 72)
                            .cornerRadius( 12)
                            .clipped()
                    
                }
                else{
                    Rectangle().fill(Color.clear).frame(width:  72,height: 72)
                }
             
            }
            
             
            
        }
        .padding()
        .background(Color("BackgroundColor").opacity(0.6))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.06), radius:  8, x: 0, y: 6)
        .sheet(isPresented:  $showEditForm){
            VacationFormView(vacationToEdit: vac)
        }
    }
    
    func shortDate(_ d: Date) -> String{
        let df = DateFormatter()
        df.dateFormat = "dd, EEE MMM"
        return df.string(from: d)
    }
}

 
