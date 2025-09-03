//
//  LetterSectionView.swift
//  LetterMatch
//
//  Created by Michael Alls Jr on 8/27/25.
//

import SwiftUI

struct LetterSelectionView: View {
    let onSelect: (String) -> Void
    let onCustomSelect: (_ target: String, _ distractors: [String]) -> Void
    
    @State private var showCustomSheet = false
    
    var body: some View {
        // All 26 uppercase letters
        let letters = (65...90).map { String(UnicodeScalar($0)!) }
        
        // Grid layout: 4 columns
        let columns = Array(repeating: GridItem(.flexible(), spacing: 20), count: 4)
        
        VStack {
            Text("Choose a letter to practice")
                .font(.largeTitle)
                .padding()
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(letters, id: \.self) { letter in
                        LetterCard(letter: letter) {
                            onSelect(letter)
                        }
                    }
                    
                    // ✅ Custom card
                    LetterCard(letter: "Custom", onTap: {
                        showCustomSheet = true
                    }, fontSize: 32) // smaller font
                }
                .padding()
            }
        }
        .sheet(isPresented: $showCustomSheet) {
            CustomLetterSheet { target, distractors in
                onCustomSelect(target, distractors)
                showCustomSheet = false
            }
        }
    }
}

#Preview {
//    LetterSelectionView {_ in
//        //do noting on selection
//    }
}
