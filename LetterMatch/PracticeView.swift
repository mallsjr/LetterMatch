//
//  PracticeView.swift
//  LetterMatch
//
//  Created by Michael Alls Jr on 8/27/25.
//

import SwiftUI

struct PracticeView: View {
    let targetLetter: String
    let onExit: () -> Void

    @State private var correct: Bool = false
    @State private var answered: Bool = false
    @State private var score: Int = 0
    @State private var finished: Bool = false
    @State private var skipped: Bool = false

    @State private var options: [String] = [] // two letters shown

    // All 26 letters, upper + lower
    let letters: [String] = {
        let upper = (65...90).map { String(UnicodeScalar($0)!) }
        let lower = (97...122).map { String(UnicodeScalar($0)!) }
        return upper + lower
    }()

    var body: some View {
        ZStack {
            if finished {
                // ✅ Finished screen
                VStack(spacing: 30) {
                    Text("🎉 You finished practicing \(targetLetter)!")
                        .font(.largeTitle)
                        .multilineTextAlignment(.center)

                    Text("Score: \(score)/5")
                        .font(.title2)

                    Button("Practice Again") {
                        restartPractice()
                    }
                    .font(.title2)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)

                    Button("Back to Main Menu") {
                        onExit()
                    }
                    .font(.title2)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding()
            } else {
                // ✅ Practice screen
                if answered && !skipped && correct {
                    Color.green.ignoresSafeArea()
                } else if answered && !skipped && !correct {
                    Color.red.ignoresSafeArea()
                } else {
                    Color.white.ignoresSafeArea()
                }

                VStack(spacing: 40) {
                    Text("Score: \(score)/5")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.top, 20)

                    Text("Tap the letter \(targetLetter) or \(targetLetter.lowercased())")
                        .font(.title2)

                    HStack(spacing: 40) {
                        ForEach(options, id: \.self) { letter in
                            LetterCard(letter: letter) {
                                if !answered {
                                    handleTap(selected: letter)
                                }
                            }
                        }
                    }

                    Button(action: {
                        skipLetter()
                    }) {
                        Text("Skip")
                            .font(.largeTitle)
                            .bold()
                            .padding(.horizontal, 100)
                            .padding(.vertical, 20)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
            }
        }
        .onAppear {
            pickNewOptions()
        }
    }

    private func handleTap(selected: String) {
        guard !answered else { return }
        answered = true

        if selected == targetLetter || selected == targetLetter.lowercased() {
            correct = true
            score += 1
            if score >= 5 {
                finished = true
                return
            }
        } else {
            correct = false
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            answered = false
            correct = false
            pickNewOptions()
        }
    }

    private func skipLetter() {
        guard !answered else { return }

        skipped = true
        answered = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            skipped = false
            answered = false
            correct = false
            pickNewOptions()
        }
    }

    private func pickNewOptions() {
        // Always include the correct letter (randomly upper or lower)
        let correctLetter = Bool.random() ? targetLetter : targetLetter.lowercased()

        // Pick a random incorrect letter
        var wrongLetter: String
        repeat {
            wrongLetter = letters.randomElement() ?? "X"
        } while wrongLetter == correctLetter ||
                wrongLetter == targetLetter ||
                wrongLetter == targetLetter.lowercased()

        // Randomize order
        options = [correctLetter, wrongLetter].shuffled()
    }

    private func restartPractice() {
        score = 0
        finished = false
        answered = false
        correct = false
        skipped = false
        pickNewOptions()
    }
}

#Preview {
    PracticeView(targetLetter: "A") {
        //Do nothing on exit
    }
}
