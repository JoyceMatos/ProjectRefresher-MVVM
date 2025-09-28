//
//  NetworkManager.swift
//  Project Refresher
//
//  Created by Joyce on 9/27/25.
//

import Foundation

/// Pros/Cons of Singletons
///
/// Pro: Global variable you can access anywhere. Makes things easier
/// ------
/// Con: Can be mutated from anywhere and can affect the entire app. Hard to debug. Should
/// be used with caution. When working with many teammates, someone can accidentally change this.
///
class NetworkManager {
    static let shared = NetworkManager()
    let baseURL = "https://api.github.com/users/"
    
    private init() {}
    
    func getFollowers(for username: String, page: Int, completion: @escaping ([Follower]?, String?)-> Void) {
        let endpoint = baseURL + "\(username)/followers?per_page=100&page=\(page)" // The per page can be a variable
        
        guard let url = URL(string: endpoint) else {
            completion(nil, "This username created an invaliad request. Please try again.")
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let _ = error {
                completion(nil, "Unable to complete your request. Please check your internet connection")
            }
            
            guard let response = response as? HTTPURLResponse,
            response.statusCode == 200 else {
                
                completion(nil, "Invalid response from the server. Please try again.")
                return
            }
            
            guard let data = data else {
                completion(nil, "The data received from the server was invalid. Please try again.")
                return
            }
            
            do {
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                let followers = try decoder.decode([Follower].self, from: data)
                completion(followers, nil)
            } catch {
                completion(nil, "The data received from the serve was invalid. Please try again.")
            }
        }
        
        task.resume()
    }
}
