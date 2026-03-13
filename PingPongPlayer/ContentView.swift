//
//  ContentView.swift
//  PingPongPlayer
//
//  Created by Noah Nemec on 6/8/25.
//

import SwiftUI

import SwiftUI

struct ScoreboardView: View {
    @StateObject private var viewModel = GameViewModel()
    @Environment(\.horizontalSizeClass) var sizeClass

    var body: some View {
        let isLandscape = sizeClass == .regular

        Group {
            if isLandscape {
                HStack(spacing: 0) {
                    playerSideView(player: viewModel.game.player1, color: .red)
                    playerSideView(player: viewModel.game.player2, color: .blue)
                }
            } else {
                VStack(spacing: 0) {
                    playerSideView(player: viewModel.game.player1, color: .red)
                    playerSideView(player: viewModel.game.player2, color: .blue)
                }
            }
        }
        .overlay(
            VStack {
                Spacer()
                if viewModel.game.isGameOver, let winner = viewModel.game.winner {
                    Text("\(winner.name) Wins!")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.black.opacity(0.6))
                        .cornerRadius(12)
                        .padding(.bottom, 10)
                }
                
                Button("Reset Game") {
                    viewModel.resetGame()
                }
                .padding()
                .background(Color.black.opacity(0.7))
                .foregroundColor(.white)
                .cornerRadius(10)
                .padding(.bottom, 20)
            }
        )
    }

    private func playerSideView(player: Player, color: Color) -> some View {
        let isServing = viewModel.game.currentServer.id == player.id

        // Drag down to subtract
        let dragGesture = DragGesture(minimumDistance: 20)
            .onEnded { value in
                if value.translation.height > 30 {
                    // Swipe down
                    viewModel.decreaseScore(for: player.id)
                }
            }

        // Tap to add
        let tapGesture = TapGesture()
            .onEnded {
                viewModel.increaseScore(for: player.id)
            }

        return ZStack {
            color
                .ignoresSafeArea()

            VStack(spacing: 20) {
                TextField("Player Name", text: Binding(
                    get: { player.name },
                    set: { newName in
                        viewModel.updatePlayerName(newName, for: player)
                    }
                ))
                .font(.title2)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 16)

                Spacer()

                Text("\(player.score)")
                    .font(.system(size: 120, weight: .bold, design: .monospaced))
                    .foregroundColor(.white)

                Spacer()
            }
            .padding(.top, 40)
        }
        .overlay(
            Rectangle()
                .stroke(isServing ? Color.yellow : Color.clear, lineWidth: 8)
                .ignoresSafeArea()
        )
        .contentShape(Rectangle())
        .simultaneousGesture(dragGesture)
        .simultaneousGesture(tapGesture)
    }
}

#Preview {
    ScoreboardView()
}
