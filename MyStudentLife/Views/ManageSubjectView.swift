//
//  ManageSubjectView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI
import SwiftData

struct ManageSubjectView: View {
    @Environment(\.modelContext)private var context
    @State private var name: String = ""
    @State private var editing: SubjectItem?
    @Query private var subjects: [SubjectItem]
    @State private var selectedSubjectID: UUID?
    
    var body: some View {
        
        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                Text("Subject Name")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Enter subject name", text: $name)
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                
                Button("Save"){
                    let s = SubjectItem(name:  name.trimmingCharacters(in:  .whitespaces) )
                    context.insert(s)
                    try? context.save()
                    name = ""
                    
                }
                .disabled(name.trimmingCharacters(in:  .whitespaces).isEmpty)
                .foregroundColor(Color("BackgroundColor"))
                .padding(8)
                .frame(maxWidth: .infinity)
                .background(name.trimmingCharacters(in: .whitespaces).isEmpty ? Color.gray : Color("PrimaryColor"))
                .cornerRadius(10)
                
                
                VStack(spacing: 12){
                    ForEach(subjects){
                        s in
                        HStack{
                            Text(s.name)
                            Spacer()
                            Button("Edit"){
                                editing = s
                                selectedSubjectID = s.id
                            }
                            .foregroundColor(selectedSubjectID == s.id ? Color("BackgroundColor") : Color("PrimaryColor"))
                            .padding(8)
                            .background(selectedSubjectID == s.id ? Color("PrimaryColor") : Color("BackgroundColor").opacity(0.7))
                            .cornerRadius(10)
                            Button(role: .destructive){
                                context.delete(s)
                                try? context.save()
                            }
                            label:{
                                Image(systemName: "trash")
                            }
                        }
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    }
                }
            }
            .padding()
        }
        
        .background(Color("BackgroundColor").opacity(0.3))
        .navigationTitle("Manage Subjects")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.light, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color("BackgroundColor").opacity(0.3), for: .navigationBar)
        .sheet(item:  $editing){
            s in
            EditSubjectView(subject: s)
        }
         

    }
  
}

 
