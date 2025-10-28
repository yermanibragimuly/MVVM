//
//  Untitled.swift
//  MVVM
//
//  Created by Yerman Ibragimuly on 28.10.2025.
//

import SwiftUI
import Combine

class FruitsViewModel: ObservableObject {
    
    @Published var fruits: [Fruits] = []
    
//    func loadFruits() {
//        NetworkManager.shared.fetchFruits { [weak self] fetchedFruits in
//            if let fetchedFruits = fetchedFruits {
//                self?.fruits = fetchedFruits
//            }
//        }
//    }
    
    func loadFruits() async {
        do {
            let fetchedFruits = try await NetworkManager.shared.fetchFruits()
            await MainActor.run {
                fruits = fetchedFruits
            }
        } catch {
            print("Error")
        }
    }
    
}
