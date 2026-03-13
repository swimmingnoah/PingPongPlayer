//
//  Player.swift
//  PingPongPlayer
//
//  Created by Noah Nemec on 6/8/25.
//


import Foundation

struct Player: Identifiable, Codable {
    let id: UUID
    var name: String
    var score: Int
    
    init(id: UUID = UUID(), name: String, score: Int = 0) {
        self.id = id
        self.name = name
        self.score = score
    }
}
