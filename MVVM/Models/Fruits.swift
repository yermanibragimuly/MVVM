//
//  Model.swift
//  MVVM
//
//  Created by Yerman Ibragimuly on 28.10.2025.
//

struct Fruits: Identifiable, Codable {
    var id: Int
    var name: String
    var family: String
    var order: String
    var genus: String
    var nutritions: Nutritions
}

struct Nutritions: Codable {
    var calories: Int
    var fat: Double
    var sugar: Double
    var carbohydrates: Double
    var protein: Double
}
