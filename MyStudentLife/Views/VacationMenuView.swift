//
//  VacationMenuView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI
import SwiftData

struct VacationMenuView: View {
    @Query(sort: \VacationItem.startDate, order: .forward) private var entries: [VacationItem]
    @State private var selectedIndex: Int = 0
    var body: some View {
        ScrollView{
            Spacer()
            Picker("Select", selection:  $selectedIndex){
                Text("Upcoming").tag(0)
                Text("Past").tag(1)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .tint(Color("PrimaryColor"))
            let now = Date()
            let entriesFiltered = selectedIndex == 0 ?  entries.filter{ ($0.endDate ?? now) >= now } :  entries.filter{($0.endDate ?? now) < now}
            
            if entriesFiltered.isEmpty{
                Text(selectedIndex == 0 ? "No upcoming vacations" : "No previous  holidays")
                    .foregroundColor( .gray)
                    .padding(.top, 40)
            }
            else{
                LazyVStack(spacing:  12){
                    ForEach(entriesFiltered){
                        e in
                        VacationCardView(vac:  e)
                            .padding( .horizontal)
                    }
                }
                .padding( .top, 8)
            }

            
        }
        .navigationTitle( "Vacations")
        .background(Color("BackgroundColor").opacity(0.3))
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.light, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color("BackgroundColor").opacity(0.3), for: .navigationBar)
     }
}

 
