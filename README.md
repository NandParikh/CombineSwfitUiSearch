
---
Description
---
This demo demostrate the use of combine framework.
It will eanble the login button after entering email and password
Also, It will show the local search using combine concept

---
Video
---
https://github.com/user-attachments/assets/0cab206c-bf12-461a-bba0-7280a2fcd60c

---
LoginView
---

```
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
                
                
                    NavigationLink {
                        SearchView()
                    } label: {
                        Text("Search")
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
```

---
LoginViewModel
---
```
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
            self.isUserFound = (self.email == "nand@gmail.com" && self.password == "123456")
            self.showMessage = true  // Only show message after login result
        }
    }
}
```

---
SearchView
---
```
import SwiftUI

struct SearchView: View {
    @StateObject private var vm = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            VStack{
                TextField("Search...", text: $vm.searchText)
                    .padding(12)
                    .background(.white)
                    .overlay {
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 1)
                            
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                
                List(vm.results, id: \.self){
                    item in
                    Text(item)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .listRowBackground(Color.green.opacity(0.1))
                    
                }.listStyle(.plain)
                    .padding(.horizontal, 20)
                    .background(Color.green.opacity(0.1).ignoresSafeArea())
            }
            .navigationTitle("Search")
            
        }
    }
}

#Preview {
    SearchView()
}
```

---
Search View Model
---
```
import SwiftUI
import Combine

class SearchViewModel : ObservableObject{
    @Published var searchText : String = ""
    @Published var results : [String] = []
    
    private var cancellables = Set<AnyCancellable>()
    private let allItems = ["Apple", "Banana", "Avacado", "Mango", "Grapes"]
    
    
    init () {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .map{
                query in self.allItems.filter{
                    query.isEmpty ? true : $0.lowercased().contains(query.lowercased())
                }
            }.assign(to: &$results)
        
    }
}
```
