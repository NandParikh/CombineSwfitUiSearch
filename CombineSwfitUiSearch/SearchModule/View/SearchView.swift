//
//  ContentView.swift
//  CombineSwfitUiSearch
//
//  Created by                     Nand Parikh on 22/09/25.
//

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
