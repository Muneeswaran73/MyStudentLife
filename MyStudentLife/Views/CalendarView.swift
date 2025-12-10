//
//  CalendarView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 06/11/25.
//

 
import SwiftUI
import SwiftData

enum CalendarFilter{
    case all, tasks, exams, vacations, classes
}

struct AnyIdentifiable: Identifiable{
    let id = UUID()
    let value: Any
}

struct CalendarView: View{
    
    @Environment(\.modelContext) private var context
    @AppStorage("userEmail") private var userEmail: String = ""
    @Query private var tasks: [TaskItem]
    @Query private var exams: [ExamItem]
    @Query private var vacations: [VacationItem]
    @Query private var classes: [ClassItem]
    @State private var selectedDate = Date()
    @State private var selectedFilter: CalendarFilter = .all
    @State private var showSearchField = false
    @State private var searchText = ""
    @State private var isSearching = false
    @State private var searchResults: [AnyIdentifiable] = []
    @State private var showAlert = false
    @Binding var selectedTab: Int
    
    init(selectedTab: Binding<Int> = .constant(0)){
        self._selectedTab = selectedTab
    }
    
 
    private var allUserItems: [Any]{
        let filteredTasks = tasks.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
        let filteredExams = exams.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
        let filteredVacations = vacations.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
        let filteredClasses = classes.filter { $0.ownerEmail.lowercased() == userEmail.lowercased() }
        
        return (filteredTasks as [Any]) + (filteredExams as [Any]) + (filteredVacations as [Any]) + (filteredClasses as [Any])
    }
    
     
    private var filteredUserItems: [Any]{
        allUserItems.filter{ item in
            switch selectedFilter{
            case .all: return true
            case .tasks: return item is TaskItem
            case .exams: return item is ExamItem
            case .vacations: return item is VacationItem
            case .classes: return item is ClassItem
            }
        }
    }
    
    private var itemsForDisplay: [AnyIdentifiable]{
        isSearching ? searchResults : filteredUserItems.map { AnyIdentifiable(value: $0) }
    }
    
    
    var body: some View{
        VStack(spacing: 10){
            
            topMenu
            
            if showSearchField{
                searchBar
            }
            
            horizontalCalendar
            
            
            verticalTimeline
            
        }
        .padding(.horizontal)
        .background(Color("BackgroundColor").opacity(0.3))
   
        .alert("No items found", isPresented: $showAlert){
            Button("OK", role: .cancel) {}
        }
    }
    
    
    private var topMenu: some View{
        HStack{
            Spacer()
            Menu{
                Button("All") { applyFilter(.all) }
                Button("Tasks") { applyFilter(.tasks) }
                Button("Exams") { applyFilter(.exams) }
                Button("Vacations") { applyFilter(.vacations) }
                Button("Classes") { applyFilter(.classes) }
            }
            label:{
                Image(systemName: "line.3.horizontal.decrease.circle")
                    .font(.title2)
                    .foregroundColor(Color("PrimaryColor"))
            }
            .background(Color("BackgroundColor").opacity(0.7))
            .foregroundColor(Color("PrimaryColor"))
            .cornerRadius(14)
            
            Spacer()
            
            HStack{
                Button{
                    changeMonth(1)
                }
                label: {
                    Text("<")
                }
                .foregroundColor(Color("PrimaryColor")).bold()
                Text("\(monthYearString(selectedDate)) ")
                    .bold()
                    .foregroundColor(Color("PrimaryColor"))
                Button{
                    changeMonth(-1)
                }
                label: {
                    Text(">")
                }
                .foregroundColor(Color( "PrimaryColor")).bold()
            }
            .frame(maxWidth: .infinity)
            .background(Color("BackgroundColor").opacity(0.7))
            .foregroundColor(Color("PrimaryColor"))
            .cornerRadius(10)
            
            Spacer()
            
            Button{
                showSearchField.toggle()
            }
            label:{
                Image(systemName: "magnifyingglass").font(.title2)
                    .foregroundColor(Color("PrimaryColor"))
            }
            .background(Color("BackgroundColor").opacity(0.7))
            .foregroundColor(Color("PrimaryColor"))
            .cornerRadius(14)
            
            Spacer()
            
            Button{
                selectedTab = 2
            }
            label:{
                Image(systemName: "plus").font(.title2)
            }
            
            .background(Color("BackgroundColor").opacity(0.7))
            .foregroundColor(Color("PrimaryColor"))
            .cornerRadius(14)
            
            Spacer()
        }
    }
    
    
    private var searchBar: some View{
        HStack{
            TextField("Search...", text: $searchText)
                .padding()
                .background(Color.gray)
                .cornerRadius(10)
            
            Button("Go"){
                performSearch()
            }
            .padding(10)
            .background(Color("BackgroundColor").opacity(0.7))
            .foregroundColor(Color("PrimaryColor"))
            .cornerRadius(10)
        }
    }
    
     
    private var horizontalCalendar: some View{
        ScrollView(.horizontal, showsIndicators: false){
            HStack(spacing: 14){
                let start = startOfMonth(selectedDate)
                ForEach(0..<daysInMonth(selectedDate), id: \.self){
                    offset in
                    let date = Calendar.current.date(byAdding: .day, value: offset, to: start)!
                    
                    VStack(spacing: 4){
                        Text(shortDayName(date))
                            .font(.caption)
                            .foregroundColor(Color("PrimaryColor"))
                        Text("\(Calendar.current.component(.day, from: date))")
                            .bold()
                            .foregroundColor(Color("PrimaryColor"))
                        HStack(spacing: 3){
                            ForEach(colorsForDate(date), id: \.self){
                                col in
                                Circle()
                                    .fill(col)
                                    .frame(width: 8, height: 8)
                            }
                        }
                    }
                    .padding(8)
                    .background(Calendar.current.isDate(date, inSameDayAs: selectedDate) ? Color("PrimaryColor")  :  Color("BackgroundColor").opacity(0.6))
                    .foregroundColor(Calendar.current.isDate(date, inSameDayAs: selectedDate) ? Color("BackgroundColor") : Color("PrimaryColor"))
                    .cornerRadius(10)
                    .onTapGesture{
                        selectedDate = date
                        isSearching = false
                    }
                }
            }
             
        }
    }
    
     
    private var verticalTimeline: some View{
        ScrollView{
            HStack(alignment: .top){
                VStack(alignment: .leading, spacing: 12){
                    let items = itemsForDisplay
                    
                    if items.isEmpty{
                        emptyState
                    }
                    
                    ForEach(0..<24, id: \.self){ hour in
                        HStack(alignment: .top){
                            Text(hourText(hour))
                                .frame(width: 60, alignment: .leading)
                                .foregroundColor(Color("PrimaryColor"))
                            
                            VStack(alignment: .leading, spacing: 6){
                                let hourItems = itemsAtHour(hour)
                                
                                ForEach(hourItems){
                                    ident in
                                    timelineItem(ident)
                                }
                            }
                        }
                        .padding(.vertical, 6)
                        .background(Color("BackgroundColor").opacity(0.6))
                        .cornerRadius(8)
                    }
                }
                Spacer()
            }
            .padding(.vertical, 4)
        }
        
    }
        
                
         
    
    private var emptyState: some View{
        VStack(spacing: 10){
            Image(systemName: "calendar.badge.exclamationmark")
                .font(.largeTitle)
                .foregroundColor(Color("PrimaryColor"))
            Text("No items found")
                .font(.headline)
                .foregroundColor(Color("BackgroundColor"))
        }
        .padding(.vertical, 40)
    }
    
    private func timelineItem(_ ident: AnyIdentifiable) -> some View{
        HStack(spacing: 8){
            Circle()
                .fill(colorForItem(ident.value))
                .frame(width: 12, height: 12)
            VStack(alignment: .leading){
                Text(displayName(ident.value))
                    .bold()
                    .font(.subheadline)
                    .foregroundColor(Color("BackgroundColor"))
                if let d = dateForIdentifiable(ident){
                    Text(timeString(d))
                        .font(.caption)
                        .foregroundColor(Color("BackgroundColor").opacity(0.7))
                }
            }
        }
        .padding(8)
        .background(Color("PrimaryColor"))
        .cornerRadius(8)
     
    }
    
  
    private func applyFilter(_ filter: CalendarFilter){
        selectedFilter = filter
        isSearching = false
    }
    
    
    private func performSearch(){
        let text = searchText.lowercased()
        
        let results = allUserItems.compactMap { item -> AnyIdentifiable? in
            if let t = item as? TaskItem, t.title.lowercased().contains(text){
                return AnyIdentifiable(value: t)
            }
            if let e = item as? ExamItem, e.name.lowercased().contains(text){
                return AnyIdentifiable(value: e)
            }
            if let v = item as? VacationItem, v.name.lowercased().contains(text){
                return AnyIdentifiable(value: v)
            }
            if let c = item as? ClassItem, c.className.lowercased().contains(text){
                return AnyIdentifiable(value: c)
            }
            return nil
        }
        
        if results.isEmpty{
            showAlert = true
            return
        }
        
        searchResults = results
        isSearching = true
        
        if let first = results.first,
           let d = dateForIdentifiable(first){
            selectedDate = d
        }
    }
    
   
    
    private func shortDayName(_ date: Date) -> String{
        let df = DateFormatter()
        df.dateFormat = "E"
        return df.string(from: date)
    }
    
    private func monthYearString(_ date: Date) -> String{
        let df = DateFormatter()
        df.dateFormat = "MMMM yyyy"
        return df.string(from: date)
    }
    
    private func startOfMonth(_ date: Date) -> Date{
        Calendar.current.date(from: Calendar.current.dateComponents([.year, .month], from: date))!
    }
    
    private func daysInMonth(_ date: Date) -> Int{
        Calendar.current.range(of: .day, in: .month, for: date)!.count
    }
    
    private func changeMonth(_ value: Int){
        selectedDate = Calendar.current.date(byAdding: .month, value: value, to: selectedDate)!
    }
    
    private func hourText(_ hour: Int) -> String{
        let df = DateFormatter()
        df.dateFormat = "h:00 a"
        let calendar = Calendar.current
        let date = calendar.date(bySettingHour: hour, minute: 0, second: 0, of: Date())!
        return df.string(from: date)
    }
    
    private func timeString(_ date: Date) -> String{
        let df = DateFormatter()
        df.dateFormat = "h:mm a"
        return df.string(from: date)
    }
    
    private func colorForItem(_ item: Any) -> Color{
        if item is TaskItem{
            return .green
        }
        if item is ExamItem{
            return .orange
        }
        if item is VacationItem{
            return .purple
        }
        if item is ClassItem{
            return .blue
        }
        return .gray
    }
    
    private func displayName(_ item: Any) -> String{
        if let t = item as? TaskItem{
            return "Task: \(t.title)"
        }
        if let e = item as? ExamItem{
            return "Exam: \(e.name)"
        }
        if let v = item as? VacationItem{
            return "Vacation: \(v.name)"
        }
        if let c = item as? ClassItem{
            return "Class: \(c.className)"
        }
        return "Item"
    }
    
    private func dateForIdentifiable(_ id: AnyIdentifiable) -> Date?{
        if let t = id.value as? TaskItem{
            return t.dueDate
        }
        if let e = id.value as? ExamItem{
            return e.date
        }
        if let v = id.value as? VacationItem{
            return v.startDate
        }
        if let c = id.value as? ClassItem{
            return c.startDate
        }
        return nil
    }
    
    private func colorsForDate(_ date: Date) -> [Color]{
        var colors: [Color] = []
        
        for item in filteredUserItems{
            if let d = dateForItem(item),
               Calendar.current.isDate(d, inSameDayAs: date){
                colors.append(colorForItem(item))
            }
        }
        
        return Array(colors.prefix(4))
    }
    
    private func dateForItem(_ item: Any) -> Date?{
        if let t = item as? TaskItem{
            return t.dueDate
        }
        if let e = item as? ExamItem{
            return e.date
        }
        if let v = item as? VacationItem{
            return v.startDate
        }
        if let c = item as? ClassItem{
            return c.startDate
        }
        return nil
    }
    
    private func itemsAtHour(_ hour: Int) -> [AnyIdentifiable]{
        let cal = Calendar.current
        
        return itemsForDisplay.compactMap{
            ident in
            guard let d = dateForIdentifiable(ident),
                  cal.isDate(d, inSameDayAs: selectedDate),
                  cal.component(.hour, from: d) == hour else{
                    return nil
            }
            return ident
        }
    }
}

