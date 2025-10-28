//
//  NetworkManager.swift
//  MVVM
//
//  Created by Yerman Ibragimuly on 28.10.2025.
//

import Foundation

//class NetworkManager {
//    static var shared = NetworkManager()
//
//    private init() {}
//
//    func fetchFruits(completion: @escaping ([Fruits]?) -> Void) {
//        guard let url = URL(string: "https://www.fruityvice.com/api/fruit/all") else {
//            print("Неправильный URL")
//            completion(nil)
//            return
//        }
//        URLSession.shared.dataTask(with: url) { data, response, error in
//            if let error {
//                print("Ошибка: \(error)")
//                completion(nil)
//                return
//            }
//            guard let data = data else {
//                print("Нет данных")
//                completion(nil)
//                return
//            }
//            do {
//                let decodedResponse = try JSONDecoder().decode([Fruits].self, from: data)
//                DispatchQueue.main.async {
//                    completion(decodedResponse)
//                }
//            } catch {
//                print(error.localizedDescription)
//            }
//        }.resume()
//    }
//}

class NetworkManager {
    static var shared = NetworkManager()
    
    private init() {}
    
    func fetchFruits() async throws -> [Fruits] {
        guard let url = URL(string: "https://www.fruityvice.com/api/fruit/all") else {
            throw NSError(domain: "Invalid URL", code: 1001, userInfo: nil)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let decodedResponse = try JSONDecoder().decode([Fruits].self, from: data)
        return decodedResponse
    }
}
