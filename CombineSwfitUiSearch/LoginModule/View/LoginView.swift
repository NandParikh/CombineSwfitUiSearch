//
//  LoginView.swift
//  CombineSwfitUiSearch
//
//  Created by                     Nand Parikh on 22/09/25.
//

import SwiftUI

struct LoginView: View {
    @StateObject private var vm = LoginViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20){
                TextField("Email", text: $vm.email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .autocapitalization(.none)
                    .overlay {
                        RoundedRectangle(cornerRadius: 5)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        
                    }
                
                SecureField("Password", text: $vm.password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .overlay {
                        RoundedRectangle(cornerRadius: 5)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        
                    }
                Button("Login"){
                    vm.login()
                }.buttonStyle(.borderedProminent)
                    .disabled(!vm.isValid)
                
                
//                Button("Search"){
                    NavigationLink {
                        SearchView()
                    } label: {
                        Text("Search")
//                    }

                    //navigator.push(SearchView())
                }.buttonStyle(.borderedProminent)
                   
                
                if vm.showMessage {
                    Text(vm.isUserFound ? "User Found" : "User Not Found")
                        .foregroundColor(vm.isUserFound ? .green : .red)
                        .transition(.opacity)
                }
                Spacer()
            }
            .padding()
            .animation(.default, value: vm.showMessage)
            
            .navigationTitle("Login")
        }
        
        
    }
}

#Preview {
    LoginView()
}
