//
//  ClassFormView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData

struct ClassFormView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = ClassViewModel()
    @Query(sort: \SubjectItem.name) private var subjects: [SubjectItem]
    @AppStorage("userEmail") private var userEmail: String = ""
    var classToEdit: ClassItem?
    
    init(classToEdit: ClassItem? = nil) {
        self.classToEdit = classToEdit
        _vm = StateObject(wrappedValue: ClassViewModel())
    }
    
    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                Text("Mode")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                Picker("Mode", selection: $vm.mode) {
                    Text("In Person").tag("InPerson")
                    Text("Online").tag("Online")
                }
                .pickerStyle(.segmented)
                
                Text(vm.mode == "Online" ? "Online Info" : "InPerson Info")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                
                Text("Class Name")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Class Name", text: $vm.className)
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                
                if vm.mode == "Online"{
                    Text("Online URL")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Online URL", text: $vm.onlineURL)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    Text("Teacher")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Teacher", text: $vm.teacher)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    Text("Teacher Email")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Teacher Email", text: $vm.teacherEmail)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                }
                else{
                    Text("Room")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Room", text: $vm.room)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    Text("Building")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Building", text: $vm.building)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                    Text("Teacher Name")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Teacher Name", text: $vm.teacher)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                }
                
                Text("Subject")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                Menu{
                    ForEach(subjects, id: \.self){
                        s in
                        Button{
                            vm.subject = s.name
                        }
                        label:{
                            Text(s.name)
                                .foregroundColor(.black)
                        }
                    }
                }
                label:{
                    HStack{
                        Text(vm.subject.isEmpty ? "Select subject" : vm.subject)
                            .foregroundColor(vm.subject.isEmpty ? .gray : .black)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .foregroundColor(.gray)
                    }
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                }
                
                HStack(alignment: .top, spacing: 16){
                    VStack(alignment: .leading){
                        Text("Start Date")
                            .font(.headline)
                            .foregroundColor(Color("PrimaryColor"))
                        DatePicker(" ", selection: $vm.startDate, displayedComponents: .date)
                            .labelsHidden()
                            .padding(3)
                            .background(Color("BackgroundColor").opacity(0.2))
                            .cornerRadius(8)
                            .tint(.black)
                    }
                    Spacer()
                    VStack(alignment: .leading){
                        Text("End Date")
                            .font(.headline)
                            .foregroundColor(Color("PrimaryColor"))
                        DatePicker(" ", selection: $vm.endDate, displayedComponents: .date)
                            .labelsHidden()
                            .padding(3)
                            .background(Color("BackgroundColor").opacity(0.2))
                            .cornerRadius(8)
                            .tint(.black)
                    }
                }
            }

            HStack(spacing: 15){
                Button("Cancel"){
                    dismiss()
                }
                .foregroundColor(Color("PrimaryColor"))
                .frame(maxWidth: .infinity)
                .padding(8)
                .background(Color("BackgroundColor").opacity(0.7))
                .cornerRadius(10)
                
                Button("Save") {
                    saveClass()
                }
                .disabled(vm.className.trimmingCharacters(in: .whitespaces).isEmpty)
                .bold()
                .foregroundColor(Color("BackgroundColor"))
                .frame(maxWidth: .infinity)
                .padding(8)
                .opacity(vm.className.trimmingCharacters(in: .whitespaces).isEmpty ? 0.6 : 1)
                .background(Color("PrimaryColor"))
                .cornerRadius(10)
            }
            if classToEdit != nil{
                HStack{
                    Spacer()
                    
                    Text("Delete")
                        .foregroundColor(.red)
                        .font(.headline)
                        .onTapGesture{
                            deleteClass()
                        }
                    
                    Spacer()
                }
            }
        }
        .tint(.black)
        
        .navigationTitle(classToEdit == nil ? "Add classes" : "Edit classes")
        .onAppear {
            if let clss = classToEdit {
                vm.mode =  clss.mode
                vm.className = clss.className
                vm.room = clss.room ?? ""
                vm.building = clss.building ?? ""
                vm.teacher = clss.teacher ?? ""
                vm.subject = clss.subject
                vm.startDate = clss.startDate
                vm.endDate = clss.endDate
                vm.onlineURL = clss.onlineURL ?? ""
                vm.teacherEmail = clss.teacherEmail ?? ""
            }
        }
    }
     private func saveClass(){
        if let clss = classToEdit{
            clss.mode = vm.mode
            clss.className = vm.className
            clss.room = vm.room
            clss.building = vm.building
            clss.teacher = vm.teacher
            clss.subject = vm.subject
            clss.startDate = vm.startDate
            clss.endDate = vm.endDate
            clss.onlineURL = vm.onlineURL
            clss.teacherEmail = vm.teacherEmail
        
        }
        else{
            let newTask = ClassItem(
                mode: vm.mode,
                className: vm.className,
                room: vm.room,
                building: vm.building,
                teacher: vm.teacher,
                subject: vm.subject,
                startDate: vm.startDate,
                endDate: vm.endDate,
                onlineURL: vm.onlineURL,
                teacherEmail: vm.teacherEmail,
                ownerEmail:  userEmail
                
            
            )
            context.insert(newTask)
        }
        try? context.save()
        dismiss()
             
    }
    
    func deleteClass(){
        guard let cls = classToEdit
        else{
            return
        }
        context.delete(cls)
        try? context.save()
        
        dismiss()
    }
    
}


 
