//
//  LetterCard.swift
//  LetterMatch
//
//  Created by Michael Alls Jr on 8/27/25.
//

import SwiftUI

struct LetterCard: View {
    
    let letter: String
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(letter)
                .font(.system(size: 96, weight: .bold))
                .foregroundColor(.primary)
                .frame(width: 150, height: 250) // Card size
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 2)
                )
                .cornerRadius(10)
                .shadow(radius: 2)
        }
    }
}

#Preview {
    LetterCard(letter: "A") {
        //do noting on tap
    }
}
