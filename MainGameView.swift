import SwiftUI

struct MainGameView: View {
    @Environment(\.dismiss) private var dismiss
    @State var state: GameState
    @State private var showDeleteConfirm = false

    var body: some View {
        VStack(spacing: 14) {
            Text("本編（仮）").font(.title.bold())

            VStack(alignment: .leading, spacing: 8) {
                Text("Day: \(state.day)")
                Text("親子の絆: \(state.bond)")
                Text("体力: \(state.health)")
                Text("旅費: \(state.money)")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(RoundedRectangle(cornerRadius: 14).fill(.thinMaterial))

            Button("1日すすめてセーブ") {
                state.day += 1
                state.bond += 1
                state.health = max(0, state.health - 1)
                try? SaveManager.save(state)
            }
            .buttonStyle(.borderedProminent)

            Button("セーブを削除してタイトルへ") {
                showDeleteConfirm = true
            }
            .buttonStyle(.bordered)
            .tint(.red)

            Spacer()
        }
        .padding()
        .navigationTitle("Orca Mermaid")
        .navigationBarTitleDisplayMode(.inline)
        .alert("セーブを削除しますか？", isPresented: $showDeleteConfirm) {
            Button("削除", role: .destructive) {
                SaveManager.deleteSave()
                dismiss()
            }
            Button("キャンセル", role: .cancel) {}
        } message: {
            Text("「つづきから」ができなくなります。")
        }
    }
}//
//  MainGameView.swift
//  OrcaMermaid
//
//  Created by J J on 2026/02/28.
//

