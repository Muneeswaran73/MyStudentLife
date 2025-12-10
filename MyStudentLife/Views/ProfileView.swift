//
//  ProfileView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 06/11/25.
//

import SwiftUI
import SwiftData
import PhotosUI

struct ProfileView: View {
    @AppStorage("userName") private var userName: String = ""
    @AppStorage("userEmail") private var userEmail: String = ""
    @Environment(\.modelContext) private var context
    @Query(sort: [SortDescriptor(\TaskItem.dueDate, order: .forward)]) private var tasks: [TaskItem]
    @Query private var classes: [ClassItem]
    @Query private var exams: [ExamItem]
    @Query private var vacations: [VacationItem]
    @Query private var subjects: [SubjectItem]

    @State private var showDeleteConfirm = false
    @State private var confirmEmail = ""
    @State private var showEditProfile = false
    @State private var profileImage: Image? = nil
    
    private var userTasks: [TaskItem] {
        tasks.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
    }
    
    var body: some View {
        ScrollView{
            VStack(spacing: 20){
                HStack{
        
                    
                    
                    Spacer()
                    Button("Edit") {
                        showEditProfile = true
                    }
                    .frame(width:  30, height:  30)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.7))
                    .foregroundColor(Color("PrimaryColor"))
                    .cornerRadius(10)
                    
                }
                Text("Profile")
                    .font(.title)
                    .bold()
                    .foregroundColor(Color("BackgroundColor"))
                    .padding(.top, 20)
                if let profileImage = profileImage{
                    profileImage
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100, height: 100)
                        .clipShape(Circle())
                }
                else{
                    Circle()
                        .fill(Color("PrimaryColor"))
                        .frame(width:  100, height:  100)
                        .overlay(
                            Text(userName.isEmpty ? "You" : String(userName.prefix(1)))
                                .font( .largeTitle)
                                .foregroundColor(Color("BackgroundColor"))
                        )
                    
                }
                 
                
                VStack(spacing: 4) {
                    Text(userName)
                        .font(.headline)
                        .foregroundColor(Color("BackgroundColor"))
                    Text(userEmail)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                VStack(spacing: 16){
                    HStack(spacing: 16){
                        StatBox(title: "Pending Tasks", count: pendingTasks)
                        StatBox(title: "Overdue Tasks", count: overdueTasks)
                    }
                    HStack(spacing: 16){
                        StatBox(title: "Tasks Completed", count: completedTasks)
                        StatBox(title: "Your Streak", count: 0)
                    }
                }
                
                VStack(spacing: 16){
                    NavigationLink("Import CSV Data"){
                        CSVTypeSelectionView()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.7))
                    .foregroundColor(Color("PrimaryColor"))
                    .cornerRadius(10)
                    
                    Button("Log out"){
                        userName = ""
                        userEmail = ""
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.7))
                    .foregroundColor(Color("PrimaryColor"))
                    .cornerRadius(10)
                    
                    Button("Delete account"){
                        showDeleteConfirm = true
                    }
                    .foregroundColor(.red)
                     
                }
                .padding(.top, 30)
                
            }
            .padding()
        }
        .background(Color("BackgroundColor").opacity(0.3))
        .sheet(isPresented: $showEditProfile) {
            EditProfileView(userName: $userName, profileImage: $profileImage)
        }
        .sheet(isPresented:  $showDeleteConfirm){
            VStack(spacing: 20){
                Text("Confirm Email to Delete Account")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Enter email", text: $confirmEmail)
                    .textInputAutocapitalization(.none)
                    .keyboardType(.emailAddress)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(10)
                Button("Delete account"){
                    if confirmEmail.lowercased() == userEmail.lowercased(){
                        deleteAllUserData()
                        userTasks.forEach{context.delete($0)}
                        try? context.save()
                        userName = ""
                        userEmail = ""
                        showDeleteConfirm = false
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(10)
                
                Button("Cancel"){
                    showDeleteConfirm = false
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color("BackgroundColor").opacity(0.7))
                .foregroundColor(Color("PrimaryColor"))
                .cornerRadius(10)
            }
            .padding()
        }
    }
    
    var pendingTasks: Int{
        userTasks.filter{ !$0.isCompleted && $0.dueDate >= Date() }.count
    }
    var overdueTasks: Int{
        userTasks.filter { !$0.isCompleted && $0.dueDate < Date() }.count
    }
    var completedTasks: Int{
        userTasks.filter { $0.isCompleted }.count
    }
    
    private func deleteAllUserData() {
        tasks.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }.forEach{
            context.delete($0)
        }
        classes.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }.forEach{
            context.delete($0)
        }
        exams.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }.forEach{
            context.delete($0)
        }
        vacations.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }.forEach{
            context.delete($0)
        }
          try? context.save()
    }
}

 
struct StatBox: View {
    let title: String
    let count: Int
    var body: some View {
        VStack{
            Text(title)
                .font(.subheadline)
                .foregroundColor(Color("PrimaryColor"))
            Text("\(count)")
                .font(.title2)
                .bold()
                .foregroundColor(Color("PrimaryColor"))
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color("BackgroundColor").opacity(0.7))
        .cornerRadius(10)
    }
}
