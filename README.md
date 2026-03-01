# OrcaMermaid
昔懐かしいプリンセスメーカーが大好きでそれをモチーフに作りました

# OrcaMermaid（オルカマーメイド）

プリンセスメーカー風の育成ADVを目指した、SwiftUI製のプロトタイプです。  
「川に捨てられた赤ちゃんが海へ流れ着き、シャチに拾われ育てられる」物語から始まります。

## スクリーンショット
- タイトル画面：`Assets.xcassets/title_main`
- プロローグ画面：`Assets.xcassets/prologue_river`

> ※スクショ画像を貼る場合は `docs/` などに入れてここに追加してください。

## 主な機能（現状）
- タイトル画面
  - 「新しいゲーム」「つづきから」
  - ロゴを切らずに表示しつつ、背景は画面いっぱいに表示（演出調整中）
- プロローグ画面（ストーリー演出）
  - タイプライター風字幕（1文字ずつ表示）
  - タップで全文表示 / 「▶」で次の文章へ
- セーブ/ロード（JSON）
  - `Documents/save.json` に保存
  - 「つづきから」はセーブがある場合のみ有効

## 技術スタック
- Swift / SwiftUI
- iOS Simulator / 実機テスト対応
- 保存：JSON（`SaveManager`）

## ディレクトリ/主要ファイル
- `TitleView.swift` : タイトル画面
- `PrologueView.swift` : プロローグ画面（画像 + 字幕）
- `TypewriterText.swift` : タイプライター表示コンポーネント
- `GameState.swift` : ゲーム状態のモデル
- `SaveManager.swift` : セーブ/ロード（JSON）
- `MainGameView.swift` : 本編（仮）画面

## セットアップ
1. Xcodeでプロジェクトを開く
2. `Assets.xcassets` に画像を追加
   - `title_main`（タイトル用）
   - `prologue_river`（プロローグ用）
3. 実行（Simulator / 実機）

## 今後の予定（例）
- 名前入力（主人公の命名）と導入演出の強化
- 育成パラメータ・スケジュール（プリメ風の月/週管理）
- マルチ言語（日本語/英語/韓国語）
- 章・イベント・選択肢分岐の追加
- UI/演出の統一（タイトル・プロローグ・本編）

## ライセンス
- 個人開発プロトタイプ（必要に応じて追記）

- # OrcaMermaid

A SwiftUI prototype inspired by classic Princess Maker-style raising sims.  
The story begins with a baby abandoned in a basket, drifting into the sea, and being found and raised by an orca.

## Screenshots
- Title screen: `Assets.xcassets/title_main`
- Prologue screen: `Assets.xcassets/prologue_river`

> Tip: Put real screenshots in `docs/` and link them here.

## Features (Current)
- Title Screen
  - "New Game" / "Continue"
  - Title logo is fully visible while keeping a full-screen mood background (WIP)
- Prologue Story Screen
  - Typewriter-style subtitles (character-by-character)
  - Tap to reveal full text / tap "▶" to advance
- Save/Load (JSON)
  - Stored at `Documents/save.json`
  - "Continue" is enabled only when a save exists

## Tech Stack
- Swift / SwiftUI
- Works on iOS Simulator & real devices
- Persistence: JSON (`SaveManager`)

## Project Structure / Key Files
- `TitleView.swift` : Title screen UI
- `PrologueView.swift` : Prologue (image + subtitles)
- `TypewriterText.swift` : Typewriter text component
- `GameState.swift` : Game state model
- `SaveManager.swift` : Save/Load (JSON)
- `MainGameView.swift` : Main (placeholder) screen

## Setup
1. Open the project in Xcode
2. Add images to `Assets.xcassets`
   - `title_main` (title)
   - `prologue_river` (prologue)
3. Run on Simulator or a real device

## Roadmap (Ideas)
- Name input (main character naming) + stronger intro sequence
- Raising parameters & scheduling (month/week loop like classic raising sims)
- Multi-language support (JA/EN/KO)
- Chapters, events, choices & branching
- Unified UI/animation polish (title/prologue/main)

## License
- Personal prototype (add your preferred license later)
