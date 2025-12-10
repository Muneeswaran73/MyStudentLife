//
//  HomeView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    
    @AppStorage("userEmail") private var userEmail: String = ""


    @Query var allclasses: [ClassItem]
    @Query var allexams: [ExamItem]
    @Query var alltasks: [TaskItem]
    @Query var allvacations: [VacationItem]
    
    private var classes: [ClassItem] {
        allclasses.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
    }
    private var exams: [ExamItem] {
        allexams.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
    }
    private var tasks: [TaskItem] {
        alltasks.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
    }
    private var vacations: [VacationItem] {
        allvacations.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
    }
    
    @State private var selectedTab: String = "All"
    @Environment(\.modelContext) private var context
    @State private var showTaskForm = false 
    var body: some View {
        VStack(spacing:  20){
            VStack(spacing:  4){
                Text(Date.now.formatted(.dateTime.weekday(.wide)))
                    .font( .title)
                    .bold()
                Text(Date.now.formatted(date: .long, time:  .omitted))
                    .font( .subheadline)
            }
            .padding(.top, 50)
            .ignoresSafeArea()
            
            ScrollView(.horizontal,showsIndicators:  false){
                HStack(spacing:  8){
                    FilterButton(title: "All", selected: $selectedTab)
                    FilterButton(title: "\(classes.count) Classes", selected: $selectedTab )
                    FilterButton(title: "\(exams.count) Exams", selected: $selectedTab)
                    FilterButton(title: "\(tasks.count) Tasks Due", selected: $selectedTab)
                    FilterButton(title: "\(vacations.count) Vacations", selected: $selectedTab)
                }
                .padding(.horizontal)
            }
             
            ScrollView{
                if allEmpty{
                    EmptyHomeView()
                }
                else{
                    VStack(spacing:  16){
                        
                        switch selectedTab{
                        case "All":
                            showAllSections()
                        case "\(classes.count) Classes":
                            
                            SectionTitle(title:  "Classes")
                            ForEach(classes){
                                item in
                                ClassCardView(cls:  item)
                            }
                        case "\(exams.count) Exams":
                            SectionTitle(title: "Exams")
                            ForEach(exams){
                                item in
                                ExamCardView(exam:  item)
                            }
                        case "\(tasks.count) Tasks Due":
                            SectionTitle(title:  "Tasks")
                            ForEach(tasks){
                                item in
                                TaskCardView(task:  item)
                            }
                        case "\(vacations.count) Vacations":
                            SectionTitle(title:  "Vacations")
                            ForEach(vacations){
                                item in
                                VacationCardView(vac:  item)
                            }
                        default:
                            EmptyHomeView()

                            
                        }
                    }
                    .padding( .horizontal)
                    .padding(.bottom, 50)
                }
            }
            
            
        }
        .background(Color("BackgroundColor").opacity(0.3))
        .ignoresSafeArea()
        
    }
    
    private var allEmpty: Bool{
        classes.isEmpty && exams.isEmpty && tasks.isEmpty && vacations.isEmpty
    }
    
    @ViewBuilder
    private func showAllSections() -> some View {
        if !classes.isEmpty{
            SectionTitle(title:  "Classes")
            ForEach(classes){
                item in
                ClassCardView(cls:  item)
            }
        }
        if !exams.isEmpty{
            SectionTitle(title:  "Exams")
            ForEach( exams){
                item in
                ExamCardView(exam: item)
            }
        }
        if !tasks.isEmpty{
            SectionTitle(title:  "Tasks")
            ForEach(tasks){
                item in
                TaskCardView( task: item)
            }
        }
        if !vacations.isEmpty{
            SectionTitle(title:  "Vacations")
            ForEach( vacations){
                item in
                VacationCardView(vac: item)
            }
        }
    }
    
}

struct EmptyHomeView: View {
    var body: some View {
        VStack(spacing:  16){
            Image(systemName:  "graduationcap.fill")
                .resizable()
                .scaledToFit()
                .frame(width:  80, height:  80)
                .foregroundColor(Color("PrimaryColor").opacity(0.9))
            Text("No Classes, tasks or exams left for today")
                .font(.body)
                .multilineTextAlignment( .center)
            
        }
        .padding(.top, 60)
    }
}

struct FilterButton: View {
    let title: String
    @Binding var selected: String
    var body: some View {
        Button{
            selected = title
        }
        label:{
            Text(title)
                .font( .system(size:  14,weight:  .semibold))
                .padding(.vertical,8)
                .padding(.horizontal,14)
                .background(selected == title ? Color("PrimaryColor") : Color("BackgroundColor").opacity(0.7))
                .foregroundColor(selected == title ? Color.white : Color("PrimaryColor"))
                .cornerRadius(8)
        }
    }
}


struct SectionTitle: View {
    let title: String
    var body: some View {
        HStack{
            Text(title)
                .font( .title3)
                .fontWeight( .semibold)
                .foregroundColor(Color("BackgroundColor"))
            Spacer()
        }
        .padding( .top,10)
    }
}
 
