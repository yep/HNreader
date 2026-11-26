//
//  LeftAlignedText.swift
//  HNreader
//

import SwiftUI

struct LeftAlignedText: View {
    private let text: AttributedString
    
    init(_ text: String, outgoingLinks: [String: URL]? = [:]) {
        var attributedText = AttributedString(text)
        let detector = try? NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)
        let matches = detector?.matches(in: text, range: NSRange(text.startIndex..., in: text)) ?? []

        for match in matches {
            guard let url = match.url,
                  let stringRange = Range(match.range, in: text),
                  let lowerBound = AttributedString.Index(stringRange.lowerBound, within: attributedText),
                  let upperBound = AttributedString.Index(stringRange.upperBound, within: attributedText)
            else {
                continue
            }

            let destination = outgoingLinks?[url.absoluteString] ?? url
            attributedText[lowerBound..<upperBound].link = destination
        }

        self.text = attributedText
    }
    
    var body: some View {
        HStack {
            Text(text)
                .multilineTextAlignment(.leading)
                .tint(.accentColor)
                #if !os(watchOS)
                .textSelection(.enabled)
                #endif
            Spacer()
        }
    }
}

#Preview {
    LeftAlignedText("Test")
        .background(.purple)
        .frame(width: 300, height: 500)
}
