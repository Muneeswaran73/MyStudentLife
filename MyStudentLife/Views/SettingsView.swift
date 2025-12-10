//
//  SettingsView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI
import SwiftData

struct SettingsView: View {
    @AppStorage("isDarkMode")  private var isDarkMode: Bool = false
    
    var body: some View {
                Form{
                    Section("Appearance"){
                        Toggle("Dark Mode", isOn:  $isDarkMode)
                    }
                    Section("Manage"){
                        NavigationLink("Manage subjects", destination:  ManageSubjectView())
                    }
                    Section("About"){
                        VStack(alignment:  .leading, spacing:  8){
                            Text("MyStudentLife")
                                .font( .headline)
                            Text("Version 1.0")
                                .font( .subheadline)
                                .foregroundColor(.secondary)
                            Text("A simple student planner app demo.")
                        }
                    }
                }
                .scrollContentBackground(.hidden)
                .background(Color("BackgroundColor").opacity(0.3))
                .navigationTitle("Settings")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarColorScheme(.light, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .toolbarBackground(Color("BackgroundColor").opacity(0.3), for: .navigationBar)
    }
}

 
