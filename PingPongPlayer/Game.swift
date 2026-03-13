//
//  Game.swift
//  PingPongPlayer
//
//  Created by Noah Nemec on 6/8/25.
//


import Foundation

struct Game: Codable {
    var player1: Player
    var player2: Player
    var isGameOver: Bool = false
    var winner: Player? = nil
    var firstServerID: UUID // ✅ Who started this game

    init(player1: Player, player2: Player, firstServerID: UUID? = nil) {
        self.player1 = player1
        self.player2 = player2
        self.firstServerID = firstServerID ?? player1.id
    }

    var currentServer: Player {
        let totalPoints = player1.score + player2.score
        let firstServer = player1.id == firstServerID ? player1 : player2

        if totalPoints < 20 {
            return (totalPoints / 2) % 2 == 0 ? firstServer : opponent(of: firstServer)
        } else {
            return totalPoints % 2 == 0 ? firstServer : opponent(of: firstServer)
        }
    }

    func opponent(of player: Player) -> Player {
        return player.id == player1.id ? player2 : player1
    }

    mutating func increaseScore(for playerID: UUID) {
        guard !isGameOver else { return }

        if player1.id == playerID {
            player1.score += 1
        } else if player2.id == playerID {
            player2.score += 1
        }

        checkGameOver()
    }

    mutating func resetForNewGame(startingServerID: UUID) {
        player1.score = 0
        player2.score = 0
        isGameOver = false
        winner = nil
        firstServerID = startingServerID
    }

    private mutating func checkGameOver() {
        let score1 = player1.score
        let score2 = player2.score
        let diff = abs(score1 - score2)

        if (score1 >= 11 || score2 >= 11), diff >= 2 {
            isGameOver = true
            winner = score1 > score2 ? player1 : player2
        }
    }
    mutating func decreaseScore(for playerID: UUID) {
        if player1.id == playerID {
            player1.score = max(player1.score - 1, 0)
        } else if player2.id == playerID {
            player2.score = max(player2.score - 1, 0)
        }

        // Reset game-over status if score changes after game ends
        isGameOver = false
        winner = nil
    }

}


