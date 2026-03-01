import SwiftUI

struct TypewriterText: View {
    let fullText: String
    var interval: TimeInterval = 0.035
    var startDelay: TimeInterval = 0.2
    var showsCursor: Bool = true
    var onFinished: (() -> Void)? = nil

    @State private var shownCount: Int = 0
    @State private var finished = false
    @State private var cursorOn = true
    @State private var typingTimer: Timer?

    var body: some View {
        HStack(spacing: 0) {
            Text(displayedText)
                .monospaced()

            if showsCursor && !finished {
                Text(cursorOn ? "▍" : " ")
                    .monospaced()
            } else if finished {
                Text(" ▶")
                    .monospaced()
                    .opacity(0.9)
            }
        }
        .onAppear {
            start()
            Timer.scheduledTimer(withTimeInterval: 0.45, repeats: true) { _ in
                cursorOn.toggle()
            }
        }
        .onDisappear {
            typingTimer?.invalidate()
        }
        .contentShape(Rectangle())
        .onTapGesture {
            if !finished {
                shownCount = fullText.count
                finish()
            } else {
                onFinished?()
            }
        }
    }

    private var displayedText: String {
        let chars = Array(fullText)
        let n = min(shownCount, chars.count)
        return String(chars.prefix(n))
    }

    private func start() {
        shownCount = 0
        finished = false

        DispatchQueue.main.asyncAfter(deadline: .now() + startDelay) {
            typingTimer?.invalidate()
            typingTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { t in
                if shownCount < fullText.count {
                    shownCount += 1
                } else {
                    t.invalidate()
                    finish()
                }
            }
        }
    }

    private func finish() {
        if !finished { finished = true }
    }
}
//  TypewriterText.swift
//  OrcaMermaid
//
//  Created by J J on 2026/02/28.
//

