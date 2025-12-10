//
//  MainTabView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
 
struct MainTabView: View {
    @State private var selectedTab = 0
    var body: some View {
        TabView(selection:  $selectedTab){
            NavigationStack{
                HomeView()
            }
            .tabItem{
                Label("Home",systemImage: "house.fill")
            }
            .tag(0)
            NavigationStack{
                CalendarView(selectedTab: $selectedTab)
            }
            .tabItem{
                Label("Calendar",systemImage: "calendar")
            }
            .tag(1)
            NavigationStack{
                 AddNewContainerView()
            }
            .tabItem{
                Image(systemName:  "plus.circle.fill")
            }
            .tag(2)
            NavigationStack{
                MenuView()
            }
            .tabItem{
                Label("Menu",systemImage: "list.bullet")
            }
            .tag(3)
            NavigationStack{
                ProfileView()
            }
            .tabItem{
                Label("Profile",systemImage: "person.crop.circle")
            }
            .tag(4)
        }
        .tint(Color("PrimaryColor"))
        .background(Color("BackgroundColor").opacity(0.7))
        
       
    }
}

 
