//
//  EditProfileView.swift
//  MyStudentLife
//
//  Created by Sabari Velan on 06/11/25.
//

import SwiftUI
import PhotosUI

struct EditProfileView: View {
    @Binding var userName: String
    @Binding var profileImage: Image?
    @Environment(\.dismiss) private var dismiss
    @State private var newName: String = ""
    @State private var selectedItem: PhotosPickerItem? = nil
    @State private var uiImage: UIImage? = nil
    
    var body: some View {
        NavigationStack{
            VStack(spacing:  12){
                Text("Edit Profile")
                    .font(.title2)
                    .bold()
                    .padding(.top)
                PhotosPicker(
                    selection: $selectedItem,
                    matching: .images,
                    photoLibrary: .shared()
                ){
                    if let profileImage = profileImage{
                        profileImage
                            .resizable()
                            .scaledToFill()
                            .frame(width: 100, height: 100)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(Color("PrimaryColor"), lineWidth: 2)
                            )
                    }
                    else{
                        Circle()
                            .fill(Color("BackgroundColor").opacity(0.7))
                            .frame(width: 100, height: 100)
                            .overlay(
                                Text(String(userName.prefix(1)))
                                    .font(.largeTitle)
                                    .foregroundColor(Color("PrimaryColor"))
                            )
                            .overlay(
                                Circle()
                                    .stroke(Color("PrimaryColor"), lineWidth: 2)
                            )
                    }
                }
                
                TextField("Name", text: $newName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .background(Color("BackgroundColor").opacity(0.3))
                    .cornerRadius(8)
                    .foregroundColor(Color.black)
                    .padding(.horizontal)
                
                Spacer()
                
                HStack(spacing:  16){
                    Button("Cancel"){
                        dismiss()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("BackgroundColor").opacity(0.7))
                    .foregroundColor(Color("PrimaryColor"))
                    .cornerRadius(10)
                    
                    Button("Save"){
                        if !newName.isEmpty{
                            userName = newName
                        }
                        dismiss()
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(newName.trimmingCharacters(in: .whitespaces).isEmpty ? Color("BackgroundColor").opacity(0.7) : Color("PrimaryColor"))
                    .foregroundColor(newName.trimmingCharacters(in: .whitespaces).isEmpty ? Color("PrimaryColor") : Color("BackgroundColor"))
                    .cornerRadius(10)
                    
                }
                .padding()
            }
            .onAppear{
                newName = userName
            }
            .onChange(of: selectedItem) {
                newItem in
                if let newItem {
                    Task {
                        if let data = try? await newItem.loadTransferable(type: Data.self),
                            let image = UIImage(data: data) {
                            uiImage = image
                            profileImage = Image(uiImage: image)
                        }
                    }
                }
            }
          
        }
    }
    
   
}

 
