//
//  NutritionsView.swift
//  MVVM
//
//  Created by Yerman Ibragimuly on 28.10.2025.
//

import SwiftUI

struct NutritionsView: View {
    
    var nutririonsInfo: Fruits
    
    var body: some View {
        VStack {
            List {
                Text("Кол-во калории: \(nutririonsInfo.nutritions.calories)")
                Text("Кол-во углеводов: \(nutririonsInfo.nutritions.carbohydrates)")
                Text("Кол-во жиров: \(nutririonsInfo.nutritions.fat)")
                Text("Кол-во белка: \(nutririonsInfo.nutritions.protein)")
                Text("Кол-во сахара: \(nutririonsInfo.nutritions.sugar)")
            }
            
        }
    }
}

#Preview {
    FruitsView()
}
