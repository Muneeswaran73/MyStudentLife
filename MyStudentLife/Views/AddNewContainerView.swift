//
//  AddNewContainerView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI

struct AddNewContainerView: View {
    @State private var selected: AddSection = .none
    
    enum AddSection{
        case none,task,`class`,exam,vacation
    }
    
    var body: some View{
        VStack{
            Text("Add New")
                .font( .largeTitle.bold())
                .padding(.top)
            
            ScrollView(.horizontal,showsIndicators:  false){
                HStack(spacing:  12){
                    sectionButton("Tasks", selected: selected == .task){
                        selected = .task
                    }
                    sectionButton("Classes", selected: selected == .class){
                        selected = .class
                    }
                    sectionButton("Exams", selected: selected == .exam){
                        selected = .exam
                    }
                    sectionButton("Vacations", selected: selected == .vacation){
                        selected = .vacation
                    }
                }
                .padding( .horizontal)
            }
            .padding(.top)
            
 
            
            Group{
                switch selected {
                case .task:
                     TaskFormView()
                case .class:
                     ClassFormView()
                case .exam:
                     ExamFormView()
                case .vacation:
                     VacationFormView()
                default:
                    VStack{
                        Spacer();
                        Text("Select a type to add")
                            .foregroundColor( .gray)
                        Spacer()
                    }
                }
            }
            .animation( .default, value:  selected)
            .padding( .horizontal)
            
            Spacer()
        }
        
        .padding( .bottom,8)
        .navigationBarHidden( true)
        .background(Color("BackgroundColor").opacity(0.3).ignoresSafeArea())
    }
    
    func sectionButton(_ text: String, selected: Bool, action: @escaping () -> Void) -> some View{
        Button(action:  action){
            Text(text)
                .fontWeight(selected ? .semibold : .regular)
                .foregroundColor( selected ?  Color("BackgroundColor") : Color("PrimaryColor"))
                .padding( .vertical, 10)
                .padding(.horizontal, 18)
                .background(selected ?  Color("PrimaryColor") : Color("BackgroundColor").opacity(0.7))
                .cornerRadius( 12)
        }
    }
}

 
