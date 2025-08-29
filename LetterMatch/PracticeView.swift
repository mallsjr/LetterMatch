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
    @State private var currentLetter: String = ""
    @State private var score: Int = 0
    @State private var finished: Bool = false
    @State private var skipped: Bool = false
    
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
                    
                    Text(currentLetter)
                        .font(.system(size: 200))
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .onTapGesture {
                            if !answered { handleTap() }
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
            pickNewLetter()
        }
    }
    
    private func handleTap() {
        // Prevent multiple taps while already answered
        guard !answered else { return }
        
        // Mark as answered immediately
        answered = true
        
        // Check correctness
        if currentLetter == targetLetter || currentLetter == targetLetter.lowercased() {
            correct = true
            score += 1
            if score >= 5 {
                finished = true
                return
            }
        } else {
            correct = false
        }
        
        // Wait, then reset
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            answered = false
            correct = false
            pickNewLetter()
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
            pickNewLetter()
        }
    }
    
    private func pickNewLetter() {
        // Build weighted pool
        var pool: [String] = []
        
        for letter in letters {
            if letter == targetLetter || letter == targetLetter.lowercased() {
                // Weight target letter more heavily
                pool.append(contentsOf: Array(repeating: letter, count: 5))
            } else {
                pool.append(letter)
            }
        }
        
        currentLetter = pool.randomElement() ?? "A"
    }
    
    private func restartPractice() {
        score = 0
        finished = false
        pickNewLetter()
    }
}

#Preview {
    PracticeView(targetLetter: "A") {
        //Do nothing on exit
    }
}
