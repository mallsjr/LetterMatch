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
    var fontSize: CGFloat = 96   // default for letters
    
    var body: some View {
        Button(action: onTap) {
            Text(letter)
                .font(.system(size: fontSize, weight: .bold))
                .foregroundColor(.primary)
                .frame(width: 150, height: 250) // Card size
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 2)
                )
                .cornerRadius(10)
                .shadow(radius: 2)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5) // shrink text if needed
        }
    }
}

#Preview {
    LetterCard(letter: "A") {
        //do noting on tap
    }
}
