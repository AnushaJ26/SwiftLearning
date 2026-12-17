//
//  ContentView.swift
//  ScoreKeeper
//
//  Created by Apple on 16/12/26.
//


import SwiftUI

struct ContentView: View {

    @State private var players: [Player] = [
        Player(name: "Elisha", score: 0),
        Player(name: "Andre", score: 0),
        Player(name: "Jasmine", score: 0)
    ]

    var body: some View {

        VStack(alignment: .leading) {

            Text("Score Keeper")
                .font(.title)
                .bold()
                .padding(.bottom)

            Grid {
                GridRow {
                    Text("Player")
                        .gridColumnAlignment(.leading)

                    Text("Score")
                }
                .font(.headline)

                ForEach($players) { $player in
                    GridRow {
                        TextField("Name", text: $player.name)

                        Text("\(player.score)")
                    }
                }
            }

            ForEach($players) { $player in
                HStack {
                    TextField("Name", text: $player.name)

                    Stepper(
                        "\(player.score)",
                        value: $player.score
                    )
                }
            }
            .padding(.vertical)

            Button("Add Player", systemImage: "plus") {
                players.append(Player(name: "", score: 0))
            }

            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
