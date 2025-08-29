//
//  ContentView.swift
//  LetterMatch
//
//  Created by Michael Alls Jr on 8/26/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedLetter: String? = nil
    
    var body: some View {
        if let letter = selectedLetter {
            PracticeView(targetLetter: letter) {
                selectedLetter = nil
            }
        } else {
            LetterSelectionView { letter in
                selectedLetter = letter
            }
        }
    }
}

#Preview {
    ContentView()
}
