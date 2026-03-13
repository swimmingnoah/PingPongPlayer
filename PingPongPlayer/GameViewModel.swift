//
//  GameViewModel.swift
//  PingPongPlayer
//
//  Created by Noah Nemec on 6/8/25.
//


import SwiftUI

class GameViewModel: ObservableObject {
    @Published var game: Game

    private let storageKey = "savedGame"
    private var previousLoserID: UUID?

    init() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode(Game.self, from: data) {
            self.game = decoded
        } else {
            let p1 = Player(name: "Player 1")
            let p2 = Player(name: "Player 2")
            self.game = Game(player1: p1, player2: p2)
        }
    }

    func increaseScore(for playerID: UUID) {
        game.increaseScore(for: playerID)
        saveGame()
    }

    func resetGame() {
        if let winner = game.winner {
            let loserID = (winner.id == game.player1.id ? game.player2.id : game.player1.id)
            previousLoserID = loserID
        }

        game.resetForNewGame(startingServerID: previousLoserID ?? game.player1.id)
        saveGame()
    }

    func updatePlayerName(_ name: String, for player: Player) {
        if game.player1.id == player.id {
            if game.player1.name != name {
                previousLoserID = nil
            }
            game.player1.name = name
        } else if game.player2.id == player.id {
            if game.player2.name != name {
                previousLoserID = nil
            }
            game.player2.name = name
        }

        saveGame()
    }

    private func saveGame() {
        if let data = try? JSONEncoder().encode(game) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }
    func decreaseScore(for playerID: UUID) {
        game.decreaseScore(for: playerID)
        saveGame()
    }

}


