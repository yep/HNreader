//
//  AuthorView.swift
//  HNreader
//

import SwiftUI

struct AuthorView: View {
    @State var viewModel = NewsItemModel()
    
    var body: some View {
        HStack {
            CommentInfoTextView(text: viewModel.newsItem?.commentInfoString)
            Spacer()
        }
        .padding(.bottom, 5)
    }
}
