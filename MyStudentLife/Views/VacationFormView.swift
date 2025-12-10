//
//  VacationFormView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 04/11/25.
//

import SwiftUI
import SwiftData
import PhotosUI

struct VacationFormView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm = VacationViewModel()
    @AppStorage("userEmail") private var userEmail: String = ""
    var vacationToEdit: VacationItem?
    
    init(vacationToEdit: VacationItem? = nil) {
        self.vacationToEdit = vacationToEdit
        _vm = StateObject(wrappedValue: VacationViewModel())
    }
    
    
    @State private var photosPickerItem: PhotosPickerItem?
    
    var body: some View{
        
        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                Text("Name")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Enter vacation name", text: $vm.name)
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                    .tint(.black)
                Text("Details")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Enter details", text: $vm.details)
                    .padding(8)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                    .tint(.black)
                Text("Start Date")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                DatePicker(" ", selection: $vm.startDate, displayedComponents: .date)
                    .labelsHidden()
                    .padding(3)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                    .tint(.black)
                
                Text("End Date")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                DatePicker(" ", selection: $vm.endDate, displayedComponents: .date)
                    .labelsHidden()
                    .padding(3)
                    .background(Color("BackgroundColor").opacity(0.2))
                    .cornerRadius(8)
                    .tint(.black)
                
                Text("Photo (optional)")
                    .font(.headline)
                    .foregroundColor(Color("PrimaryColor"))
                
                if let data = vm.imageData, let ui = UIImage(data: data){
                    Image(uiImage: ui)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 160)
                        .cornerRadius(12)
                }
                else{
                    Rectangle()
                        .fill(Color(.systemGray5))
                        .frame(height: 160)
                        .overlay(Text("No Photo Selected").foregroundColor(.gray))
                        .cornerRadius(12)
                }
                PhotosPicker(selection: $photosPickerItem, matching: .images){
                    Text("Select Photo")
                        .foregroundColor(Color("PrimaryColor"))
                        .padding(8)
                        .frame(maxWidth: .infinity)
                        .background(Color("BackgroundColor").opacity(0.7))
                        .cornerRadius(8)
                }
                .onChange(of: photosPickerItem){
                    item in
                    Task{
                        if let item = item,
                           let data = try? await item.loadTransferable(type: Data.self){
                            vm.imageData = data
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
                    
                    Button("Save"){
                        saveVacation()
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
                if vacationToEdit != nil{
                    HStack{
                        Spacer()
                        
                        Text("Delete")
                            .foregroundColor(.red)
                            .font(.headline)
                            .onTapGesture{
                                deleteVacation()
                            }
                        
                        Spacer()
                    }
                }
                
            }
        }
        .navigationTitle(vacationToEdit == nil ? "Add Vacation" : "Edit Vacation")
        .tint( .black)
        .onAppear{
                if let vacation = vacationToEdit{
                    vm.name  = vacation.name
                    vm.details = vacation.details ?? ""
                    vm.startDate = vacation.startDate
                    vm.endDate = vacation.endDate
                    vm.imageData = vacation.imageData
                }
          }
    }
         
    func saveVacation(){
        if let vacation = vacationToEdit{
            vacation.name = vm.name
            vacation.details = vm.details
            vacation.startDate = vm.startDate
            vacation.endDate = vm.endDate
            vacation.imageData = vm.imageData
            
        }
        else{
            let newVacation = VacationItem(
                
                name: vm.name,
                details:  vm.details,
                startDate:  vm.startDate,
                endDate:  vm.endDate,
                imageData:  vm.imageData,
                ownerEmail:  userEmail
            )
            context.insert(newVacation)
        }
        try? context.save()
        dismiss()
        
    }
    func deleteVacation(){
        guard let vacation = vacationToEdit
        else{
            return
        }
        context.delete(vacation)
        try? context.save()
        
        dismiss()
    }

    
}
 
 
