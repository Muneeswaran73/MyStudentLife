//
//  ExamFormView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData

struct ExamFormView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = ExamViewModel()
    @Query(sort: \SubjectItem.name) private var subjects: [SubjectItem]
    @AppStorage("userEmail") private var userEmail: String = ""
    
    var examToEdit: ExamItem?
    
    init(examToEdit: ExamItem? = nil) {
        self.examToEdit = examToEdit
        _vm = StateObject(wrappedValue: ExamViewModel())
    }
    
    
    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                Text("Exam Name")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Enter exam name", text: $vm.name)
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                    .tint(.black)
                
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
                Text("Mode")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                Picker("Mode", selection: $vm.mode){
                    Text("In Person").tag("InPerson")
                    Text("Online").tag("Online")
                }
                .pickerStyle(.segmented)
                
                if vm.mode == "Online"{
                    Text("Online URL")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Enter online URL", text: $vm.onlineURL)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                        .tint(.black)
                    }
                else{
                    Text("Seat #")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Enter seat number", text: $vm.seat)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                        .tint(.black)
                    Text("Room")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    TextField("Enter room", text: $vm.room)
                        .padding(8)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                        .tint(.black)
                }
                
                HStack(spacing: 16){
                    VStack(alignment: .leading){
                        Text("Date")
                            .font(.headline)
                            .foregroundColor(Color("PrimaryColor"))
                        DatePicker(" ", selection: $vm.date, displayedComponents: .date)
                            .labelsHidden()
                            .padding(3)
                            .background(Color("BackgroundColor").opacity(0.2))
                            .cornerRadius(8)
                            .tint(.black)
                    }
                    Spacer()
                    VStack(alignment: .leading){
                        Text("Time")
                        .font(.headline)
                        .foregroundColor(Color("PrimaryColor"))
                    DatePicker(" ", selection: $vm.time, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                        .padding(3)
                        .background(Color("BackgroundColor").opacity(0.2))
                        .cornerRadius(8)
                        .tint(.black)
                    }
                }
                Text("Duration (In Minutes)")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Enter duration", text: $vm.duration)
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                    .keyboardType(.numberPad)
                    .tint(.black)
                }
                
            
            HStack(spacing: 15){
                Button("Cancel"){
                    dismiss()
                }
                .foregroundColor(Color("PrimaryColor"))
                .frame(maxWidth: .infinity)
                .padding(8)
                .background(Color.black.opacity(0.7))
                .cornerRadius(10)
                            
                Button("Save"){
                    saveExam()
                }
                .disabled(vm.name.trimmingCharacters(in: .whitespaces).isEmpty)
                .bold()
                .foregroundColor(Color("BackgroundColor"))
                .frame(maxWidth: .infinity)
                .padding(8)
                .opacity(vm.name.trimmingCharacters(in: .whitespaces).isEmpty ? 0.6 : 1)
                .background(Color("PrimaryColor"))
                .cornerRadius(10)
            }
            
            if examToEdit != nil{
                HStack{
                    Spacer()
                    
                    Text("Delete")
                        .foregroundColor(.red)
                        .font(.headline)
                        .onTapGesture{
                            deleteExam()
                        }
                    
                    Spacer()
                }
            }
        }
        .tint(.black)
        .navigationTitle(examToEdit == nil ? "Add Exams" : "Edit Exams")
        .onAppear{
            if let ex = examToEdit{
                vm.name = ex.name
                vm.subject = ex.subject
                vm.mode = ex.mode
                vm.seat = ex.seat ?? ""
                vm.room = ex.room ?? ""
                vm.onlineURL = ex.onlineURL ?? ""
                vm.date = ex.date
                vm.time = ex.time
                vm.duration = ex.durationMinutes.map { String($0) } ?? ""
                
            }
        }
    }
    
    func saveExam(){
        if let ex = examToEdit{
            ex.name = vm.name
            ex.subject = vm.subject
            ex.mode = vm.mode
            ex.seat = vm.seat
            ex.room = vm.room
            ex.onlineURL = vm.onlineURL
            ex.date = vm.date
            ex.time = vm.time
            ex.durationMinutes = Int(vm.duration)
        }
        else{
            let newExam = ExamItem(
                name:  vm.name,
                subject:  vm.subject,
                mode:  vm.mode,
                seat:  vm.seat,
                room:  vm.room,
                onlineURL:  vm.onlineURL,
                date:  vm.date,
                time:  vm.date,
                durationMinutes: Int(vm.duration),
                ownerEmail:  userEmail
               
                
            )
            context.insert(newExam)
        }
        try? context.save()
        dismiss()
        
    }
    func deleteExam(){
        guard let exam = examToEdit
        else{
            return
        }
        context.delete(exam)
        try? context.save()
        
        dismiss()
    }
}
 
