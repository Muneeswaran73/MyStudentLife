//
//  CSVUploadView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 07/11/25.
//

import SwiftUI
import SwiftData
import UniformTypeIdentifiers

struct CSVUploadView: View {
    @AppStorage("userEmail") private var userEmail: String = ""

    let dataType: String
    @Environment(\.modelContext) private var context
    @State private var selectedFile: URL?
    @State private var showImporter = false
    @State private var importCount = 0
    var body: some View {
        VStack(spacing: 20){
            Text("Import \(dataType) Data")
                .font(.title2.bold())
                .foregroundColor(Color("PrimaryColor"))
                .padding(.top)
            Button("Browse CSV File"){
                showImporter = true
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color("BackgroundColor").opacity(0.7))
            .cornerRadius(12)
            .foregroundColor(Color("PrimaryColor"))
            
            if let file = selectedFile{
                Text("Selected: \(file.lastPathComponent)")
                    .font( .caption)
                    .foregroundColor(Color("BackgroundColor"))
            }
            Button("Import Now"){
                if let file = selectedFile{
                    loadCSV(from: file)
                }
            }
            .foregroundColor(Color("PrimaryColor"))
                            
            
            if importCount > 0{
                Text("Imported \(importCount) \(dataType) items successfully!!!")
                    .foregroundColor(.black)
                    .padding(.top)
                
            }
            Spacer()
            
        }
        .padding()
        .toolbarColorScheme(.light, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color("BackgroundColor").opacity(0.3), for: .navigationBar)
        .background(Color("BackgroundColor").opacity(0.3).ignoresSafeArea())
        .fileImporter(
            isPresented:  $showImporter,
            allowedContentTypes:  [UTType.commaSeparatedText],
            allowsMultipleSelection:  false){
            result in
            switch result{
            case .success(let urls): selectedFile = urls.first
            case .failure(let error): print("Import failed: \(error.localizedDescription)")
                
            }
        }
         
    }
    
    func loadCSV(from url: URL){
        do {
            let content = try String(contentsOf:  url)
            let rows = content
                .components(separatedBy:  .newlines)
                .filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
            
            var count = 0
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"
                  
            let timeFormatter = DateFormatter()
            timeFormatter.dateFormat = "HH:mm"
            
            for (index,row) in rows.enumerated(){
                if index == 0 { continue }
                let cols = row.split(separator: ",").map { String($0).trimmingCharacters(in: .whitespaces) }
                if cols.isEmpty { continue }
                
                switch dataType {
                    
                case "Exam":
                    if cols.count >= 6{
                        let date = dateFormatter.date(from: cols[4]) ?? Date()
                        let time = timeFormatter.date(from: cols[5]) ?? Date()
                        
                        let exam = ExamItem(
                            name:  cols[0],
                            subject:  cols[1],
                            mode:  "InPerson",
                            seat:  cols[2],
                            room:  cols[3],
                            onlineURL:  nil,
                            date:  date,
                            time:  time,
                            durationMinutes: 0,
                            ownerEmail: userEmail
                        )
                        context.insert(exam)
                        count += 1
                    }
                    
                
                case "Class":
                    if cols.count >= 7{
                        
                        let start = dateFormatter.date(from: cols[5]) ?? Date()
                        let end = dateFormatter.date(from: cols[6]) ?? Date()
                        
                        let cls = ClassItem(
                            mode: "InPerson",
                            className:  cols[0],
                            room:  cols[1],
                            building:  cols[2],
                            teacher:  cols[3],
                            subject:  cols[4],
                            startDate:  start,
                            endDate:  end,
                            onlineURL:  nil,
                            teacherEmail:  "" ,
                            ownerEmail:  userEmail
                        )
                        context.insert(cls)
                        count += 1
                    }
                    
                    
                case "Task":
                    if cols.count >= 4{
                        
                        let date = dateFormatter.date(from: cols[2]) ?? Date()
                        let time = timeFormatter.date(from: cols[3]) ?? Date()
                        
                        let task = TaskItem(
                            title: cols[0],
                            details:  cols[1],
                            subject:  "",
                            type:  cols[2],
                            dueDate:  date,
                            time:  time,
                            ownerEmail:  userEmail
                        )
                        context.insert(task)
                        count += 1
                    }
                    

                case "Vacation":
                    if cols.count >= 4 {
                        
                        let start = dateFormatter.date(from: cols[2]) ?? Date()
                        let end = dateFormatter.date(from: cols[3]) ?? Date()
                        
                        let vacation = VacationItem(
                            name: cols[0],
                            details:  cols[1],
                            startDate:  start,
                            endDate:  end,
                            imageData:  Data(),
                            ownerEmail:  userEmail
                        )
                        context.insert(vacation)
                        count += 1
                    }
                default:
                    break
                }
            }
            try? context.save()
            self.importCount = count
        }
        catch{
            print("CSV loading failed:", error.localizedDescription)
        }
    }
}

 
