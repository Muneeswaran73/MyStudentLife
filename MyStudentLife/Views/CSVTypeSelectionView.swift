//
//  CSVTypeSelectionView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 07/11/25.
//

import SwiftUI

struct CSVTypeSelectionView: View {
    var body: some View {
        VStack(spacing:  25){
            Text("Choose Data Type to Import")
                .font(.title2.bold())
                .foregroundColor(Color("PrimaryColor"))
                .padding(.top, 20)
            NavigationLink{
                CSVUploadView(dataType: "Exam")
            }
            label: {
                Text("Import Exam CSV")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.6))
                    .foregroundColor(Color("PrimaryColor"))
                    .cornerRadius(12)
            }
            
            NavigationLink{
                CSVUploadView(dataType: "Task")
            }
            label: {
                Text("Import Task CSV")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.6))
                    .foregroundColor(Color("PrimaryColor"))
                    .cornerRadius(12)
            }
            
            NavigationLink{
                CSVUploadView(dataType: "Class")
            }
            label: {
                Text("Import Class CSV")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.6))
                    .foregroundColor(Color("PrimaryColor"))
                    .cornerRadius(12)
            }
            
            NavigationLink{
                CSVUploadView(dataType: "Vacation")
            }
            label: {
                Text("Import Vacation CSV")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.6))
                    .foregroundColor(Color("PrimaryColor"))
                    .cornerRadius(12)
            }
            Spacer()
        }
        .padding()
        .background(Color("BackgroundColor").opacity(0.3))
        .navigationTitle("Select type")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.light, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color("BackgroundColor").opacity(0.3), for: .navigationBar)
    }
}

 
