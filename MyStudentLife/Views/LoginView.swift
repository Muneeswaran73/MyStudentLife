//
//  LoginView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 06/11/25.
//

import SwiftUI

struct LoginView: View {
    @AppStorage("userName") private var userName: String = ""
    @AppStorage("userEmail") private var userEmail: String = ""
    @State private var name = ""
    @State private var email = ""
    
    var body: some View {
        VStack(spacing: 24){
            VStack(spacing: 6){
                Text("Welcome")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(Color("PrimaryColor"))
                TextField("Enter your name : ", text:  $name)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.3))
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color("PrimaryColor").opacity(0.2), lineWidth: 1))
                TextField("Enter your mail id : ", text:  $email)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.3))
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color("PrimaryColor").opacity(0.2)))
                Button("Login"){
                    userName = name
                    userEmail = email.lowercased()
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color("BackgroundColor") )
                .foregroundColor(Color("PrimaryColor"))
                .cornerRadius(10)
                .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty ||
                          email.trimmingCharacters(in: .whitespaces).isEmpty)
                
               
            }
             
            
        }
        .padding(8)
 
    }
}

 
