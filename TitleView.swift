import SwiftUI

struct TitleView: View {
    @State private var showPrologue = false
    @State private var showMain = false

    @State private var gameState: GameState? = nil
    @State private var showNewGameConfirm = false
    @State private var errorMessage: String? = nil

    var body: some View {
        NavigationStack {
            ZStack {
                // 背景：画面いっぱい（雰囲気）
                // 背景：上は完全そのまま（透明感）、下だけ暗く＆ボカす
                Image("title_main")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                    .overlay(alignment: .bottom) {
                        Image("title_main")
                            .resizable()
                            .scaledToFill()
                    }
                // ロゴ：全部見せる（切らない）
                Image("title_main")
                    .resizable()
                    .scaledToFit()
                    .padding(.horizontal, 16)
                    .padding(.bottom, 140) // ボタンに被らないように
                    .shadow(radius: 12)

                // ↓ あなたのボタンUI（今のまま）
                VStack {
                    Spacer()
                    // ボタンのVStack...
                }
                VStack {
                    Spacer()

                    VStack(spacing: 12) {
                        Button {
                            if SaveManager.hasSave() {
                                showNewGameConfirm = true
                            } else {
                                prepareNewGameAndShowPrologue()
                            }
                        } label: {
                            primaryButtonLabel("新しいゲーム", systemImage: "sparkles")
                        }

                        Button {
                            continueGame()
                        } label: {
                            primaryButtonLabel("つづきから", systemImage: "arrow.clockwise")
                        }
                        .disabled(!SaveManager.hasSave())
                        .opacity(SaveManager.hasSave() ? 1.0 : 0.45)
                    }
                    .padding(.horizontal, 28)
                    .padding(.bottom, 34)
                }
            }
            .alert("新しいゲームを開始", isPresented: $showNewGameConfirm) {
                Button("セーブを消して開始", role: .destructive) {
                    SaveManager.deleteSave()
                    prepareNewGameAndShowPrologue()
                }
                Button("キャンセル", role: .cancel) { }
            } message: {
                Text("今のセーブデータは消えます。よろしいですか？")
            }
            .alert("エラー", isPresented: .constant(errorMessage != nil)) {
                Button("OK", role: .cancel) { errorMessage = nil }
            } message: {
                Text(errorMessage ?? "")
            }
            .navigationDestination(isPresented: $showPrologue) {
                PrologueView {
                    showMain = true
                }
            }
            .navigationDestination(isPresented: $showMain) {
                if let state = gameState {
                    MainGameView(state: state)
                } else {
                    Text("ロードに失敗しました").foregroundStyle(.red)
                }
            }
        }
    }

    private func primaryButtonLabel(_ title: String, systemImage: String) -> some View {
        HStack {
            Image(systemName: systemImage)
            Text(title).font(.system(size: 18, weight: .bold))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .foregroundStyle(.white)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.18))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.25), lineWidth: 1)
                )
        )
        .shadow(radius: 10)
    }

    private func prepareNewGameAndShowPrologue() {
        let newState = GameState.newGame()
        do {
            try SaveManager.save(newState)
            gameState = newState
            showPrologue = true
        } catch {
            errorMessage = "セーブ作成に失敗: \(error.localizedDescription)"
        }
    }

    private func continueGame() {
        do {
            let loaded = try SaveManager.load()
            gameState = loaded
            showMain = true
        } catch {
            errorMessage = "ロードに失敗: \(error.localizedDescription)"
        }
    }
}//
//  TitleView.swift
//  OrcaMermaid
//
//  Created by J J on 2026/02/28.
//

