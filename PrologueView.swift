import SwiftUI

struct PrologueView: View {
    let onFinish: () -> Void

    private let pages: [String] = [
        "ある日——\n川のほとりに、ひとつの籠が捨てられていた。",
        "中にいたのは、まだ小さな赤ん坊。\n誰かの手で、そっと川へ流されたのだ。",
        "籠は、静かな流れに運ばれ、\n森を抜け、岩場をすべり、やがて海へ——",
        "潮に揺られながら、赤ん坊は目を覚ます。\n泣き声は波にまぎれ、空へ消えていった。",
        "そのとき。\n深い青の向こうから、\n黒と白の影が近づいてくる——",
        "シャチだった。\nその瞳は恐ろしくもなく、ただ、まっすぐだった。\n「ここにいるの？」とでも言うように。"
    ]

    @State private var pageIndex: Int = 0

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let insets = proxy.safeAreaInsets

            ZStack {
                // ✅ 全画面で必ず埋める（枠なし）
                // 画像が右寄りに切れやすいので、右寄せのアンカーで表示
                Image("prologue_river")
                    .resizable()
                    .scaledToFill()
                    .frame(width: size.width, height: size.height)
                    .clipped()
                    .ignoresSafeArea()
                // ✅ 字幕
                VStack {
                    Spacer()

                    VStack {
                        TypewriterText(
                            fullText: pages[pageIndex],
                            interval: 0.035,
                            startDelay: 0.25,
                            showsCursor: true,
                            onFinished: { nextPage() }
                        )
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color.black.opacity(0.58))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 18)
                    .padding(.bottom, insets.bottom + 18)
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .statusBarHidden(true) // ← 白いバー対策（確実）
    }

    private func nextPage() {
        if pageIndex < pages.count - 1 {
            pageIndex += 1
        } else {
            onFinish()
        }
    }
}
