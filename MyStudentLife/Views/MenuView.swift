//
//  MenuView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI

struct MenuView: View {
     
    
    var body: some View {
        NavigationStack{
            VStack(spacing:  12){
                Text("Menu")
                    .font( .largeTitle.bold())
                    .padding(.top)
                let columns = Array(repeating: GridItem(.flexible(), spacing:  18), count:  2)
                
                LazyVGrid(columns:  columns, spacing:  18){
                    navTile(title: "Tasks", iconEmoji: "📝", dest: TasksMenuView())
                    navTile(title: "Classes", iconEmoji: "📚", dest: ClassesMenuView())
                    navTile(title: "Exams", iconEmoji: "🖊️", dest:  ExamsMenuView())
                    navTile(title: "Vacations", iconEmoji: "🏖️", dest:  VacationMenuView())
                    navTile(title: "Xtra", iconEmoji: "⚡", dest:  XtraMenuView())
                    navTile(title: "Settings", iconEmoji: "⚙️", dest:  SettingsView())
                    
                }
                .padding( .horizontal)
                .padding(.top,6)
                
                Spacer()
            }
            .background(Color("BackgroundColor").opacity(0.3).ignoresSafeArea())

        }
    }
    
    @ViewBuilder
    func navTile<Destination: View>(title: String, iconEmoji: String, dest: Destination) -> some View{
        NavigationLink(destination:  dest){
            VStack(spacing:  8){
                Text(iconEmoji)
                    .font( .system(size:  36))
                    .foregroundColor(Color("PrimaryColor"))
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(Color("PrimaryColor"))
            }
            
            .frame(width:  110,height:  110)
            .background(Color("BackgroundColor").opacity(0.7))
            .cornerRadius( 16)
            .shadow(color:  Color.black.opacity(0.04), radius:  6, x: 0,y: 4)
            
        }
    }
}

 
