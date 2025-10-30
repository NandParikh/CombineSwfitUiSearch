//
//  LoginViewModel.swift
//  CombineSwfitUiSearch
//
//  Created by                     Nand Parikh on 22/09/25.
//

import SwiftUI
import Combine

class LoginViewModel : ObservableObject{
    @Published var email: String = ""
    @Published var password: String = ""
    
    @Published var isValid = false
    @Published var isLoginTapped = false
    @Published var isUserFound = false
    @Published var showMessage = false

    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        Publishers.CombineLatest($email, $password)
            .map {
                email, password in
                return email.contains("@") && password.count >= 6
            }.assign(to: &$isValid)
        
        
        // Reset state when user starts typing
        Publishers.Merge($email, $password)
            .sink { [weak self] _ in
                guard let self = self else { return }
                self.showMessage = false
                self.isUserFound = false
            }
            .store(in: &cancellables)
    }
    
    func login(){
        DispatchQueue.main.asyncAfter(deadline: .now() + 1){
            self.isUserFound = (self.email == "test@gmail.com" && self.password == "123456")
            self.showMessage = true  // Only show message after login result
        }
    }
    
    
}
