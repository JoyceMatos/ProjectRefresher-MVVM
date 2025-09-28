//
//  User.swift
//  Project Refresher
//
//  Created by Joyce on 9/27/25.
//

import Foundation

struct User: Codable {
    var id: String
    var login: String
    var avatarUrl: String
    var name: String?
    var location: String?
    var bio: String?
    var publicRepos: Int
    var publicGists: Int
    var htmlUrl: String
    var following: Int
    var followers: Int
    var createdAt: String
}
