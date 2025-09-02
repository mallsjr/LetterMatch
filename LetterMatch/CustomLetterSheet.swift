//
//  CustomLetterSheet.swift
//  LetterMatch
//
//  Created by Michael Alls Jr on 9/2/25.
//

import SwiftUI

struct CustomLetterSheet: View {
    @State private var targetLetter: String = ""
    @State private var distractorInput: String = ""
    
    let onDone: (_ target: String, _ distractors: [String]) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Target Letter")) {
                    TextField("Enter target letter", text: $targetLetter)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                }
                
                Section(header: Text("Distractor Letters")) {
                    TextField("Enter distractors (comma separated)", text: $distractorInput)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                }
            }
            .navigationTitle("Custom Practice")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Start") {
                        let distractors = distractorInput
                            .split(separator: ",")
                            .map { $0.trimmingCharacters(in: .whitespaces) }
                            .filter { !$0.isEmpty }
                        if !targetLetter.isEmpty {
                            onDone(targetLetter, distractors)
                        }
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        onDone("", [])
                    }
                }
            }
        }
    }
}

#Preview {
    //CustomLetterSheet()
}
