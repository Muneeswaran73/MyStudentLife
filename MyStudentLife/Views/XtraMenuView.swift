//
//  XtraMenuView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI

struct XtraMenuView: View {
    @State private var isAcademic = true
    
    var body: some View {
        VStack{
            
            Picker("Select", selection:   $isAcademic){
                Text("Acedemic").tag(true)
                Text("Non-Acedemic").tag(false)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .tint(Color("PrimaryColor"))
            
            
            Spacer()
            
            Text(isAcademic ? "Acedemic extras here" : "Non-acedemic extras here")
                .foregroundColor( .gray)
            Spacer()
        }
        .navigationTitle("Xtra")
        .background(Color("BackgroundColor").opacity(0.3))
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.light, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color("BackgroundColor").opacity(0.3), for: .navigationBar)
    }
}

 
