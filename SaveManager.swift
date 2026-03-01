import Foundation

enum SaveManager {
    private static let fileName = "save.json"

    private static var fileURL: URL {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return dir.appendingPathComponent(fileName)
    }

    static func hasSave() -> Bool {
        FileManager.default.fileExists(atPath: fileURL.path)
    }

    static func save(_ state: GameState) throws {
        let data = try JSONEncoder().encode(state)
        try data.write(to: fileURL, options: [.atomic])
    }

    static func load() throws -> GameState {
        let data = try Data(contentsOf: fileURL)
        return try JSONDecoder().decode(GameState.self, from: data)
    }

    static func deleteSave() {
        try? FileManager.default.removeItem(at: fileURL)
    }
}//
//  SaveManager.swift
//  OrcaMermaid
//
//  Created by J J on 2026/02/28.
//

