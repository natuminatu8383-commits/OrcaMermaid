import Foundation

struct GameState: Codable, Equatable {
    var day: Int
    var bond: Int
    var health: Int
    var money: Int

    static func newGame() -> GameState {
        GameState(day: 1, bond: 50, health: 50, money: 0)
    }
}
