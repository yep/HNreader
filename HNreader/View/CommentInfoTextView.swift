//
//  CommentInfoTextView.swift
//  HNreader
//

import SwiftUI

struct CommentInfoTextView: View {
    let text: String?

    var body: some View {
        Text(text ?? "")
            .font(.subheadline)
            .foregroundStyle(.gray)
            #if os(watchOS)
            .lineLimit(2)
            #else
            .lineLimit(1)
            #endif
            .truncationMode(.tail)
    }
}
