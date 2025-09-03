//
//  ContentView.swift
//  LetterMatch
//
//  Created by Michael Alls Jr on 8/26/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedLetter: String? = nil
    @State private var customTarget: String? = nil
    @State private var customDistractors: [String] = []
    
    var body: some View {
        if let letter = selectedLetter {
            PracticeView(targetLetter: letter) {
                selectedLetter = nil
            }
        } else if let custom = customTarget {
            PracticeView(
                targetLetter: custom,
                onExit: {
                    customTarget = nil
                    customDistractors = []
                },
                customDistractors: customDistractors
            )
        } else {
            LetterSelectionView { letter in
                selectedLetter = letter
            } onCustomSelect: { target, distractors in
                if !target.isEmpty {
                    customTarget = target
                    customDistractors = distractors
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
