//
//  EditSubjectView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI
import SwiftData

struct EditSubjectView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext)private var context
    @State private var name: String
    var subject: SubjectItem
    
    init(subject: SubjectItem){
        self.subject = subject
        _name = State(initialValue:  subject.name)
    }
    var body: some View {
        NavigationStack{
            VStack(spacing: 20){
                TextField("Subject Name", text: $name)
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                    .padding()
                
                HStack(spacing: 15){
                    Button("Cancel"){
                        dismiss()
                    }
                    .foregroundColor(Color("PrimaryColor"))
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.7))
                    .cornerRadius(10)
                    
                    Button("Save"){
                        subject.name = name.trimmingCharacters(in: .whitespaces)
                        try? context.save()
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                    .bold()
                    .foregroundColor(Color("BackgroundColor"))
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .opacity(name.trimmingCharacters(in: .whitespaces).isEmpty ? 0.6 : 1)
                    .background(Color("PrimaryColor"))
                    .cornerRadius(10)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationTitle("Edit Subject")
        }
    }
    
}
