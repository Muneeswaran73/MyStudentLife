//
//  SubjectItem.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 05/11/25.
//

import SwiftUI
import SwiftData

@Model
class SubjectItem: Identifiable{
    var id: UUID = UUID()
    var name: String

    init(name: String) {
        self.name = name
        
    }
}

