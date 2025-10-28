//
//  ContentView.swift
//  MVVM
//
//  Created by Yerman Ibragimuly on 28.10.2025.
//

import SwiftUI

struct FruitsView: View {
    
    @StateObject private var viewModel = FruitsViewModel()
    
    var body: some View {
        NavigationView {
            NavigationStack {
                List {
                    ForEach(viewModel.fruits) { fruit in
                        NavigationLink(destination: NutritionsView(nutririonsInfo: fruit)) {
                            Text(fruit.name)
                        }
                    }
                }
            } .task {
                await viewModel.loadFruits()
            }
            //            .onAppear() {
            //                viewModel.loadFruits()
            //        }
        }
    }
}

#Preview {
    FruitsView()
}
