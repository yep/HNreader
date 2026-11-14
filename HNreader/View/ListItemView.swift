//
//  ListItemView.swift
//  HNreader
//

import SwiftUI

struct ListItemView: View {
    @State var viewModel = NewsItemModel()
    @State var id: Int {
        didSet {
            viewModel.fetch(id: id)
        }
    }
    
    var body: some View {
        VStack {
            if viewModel.error != nil {
                Button {
                    viewModel.retry(id: id)
                } label: {
                    Label("Refresh", systemImage: "arrow.clockwise")
                }
            } else {
                HStack {
                    Text(viewModel.newsItem?.title ?? "")
                    Spacer()
                }
                HStack {
                    CommentInfoTextView(text: viewModel.newsItem?.commentInfoString)
                    Spacer()
                }
            }
        }
        .frame(minHeight: viewModel.newsItem == nil ? 100 : 0)
        .onAppear {
             viewModel.fetch(id: id)
        }
    }
}

#Preview {
    ListItemView(id: 1).frame(width: 300, height: 500)
}
