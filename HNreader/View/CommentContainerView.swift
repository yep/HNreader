//
//  CommentContainerView.swift
//  HNreader
//

import SwiftUI

struct CommentContainerView: View {
    private enum Constants {
        static let batchSize = 10
    }

    @State var viewModel = NewsItemModel()
    @State var id: Int
    @State private var visibleCommentCount = Constants.batchSize

    var body: some View {
        ScrollView {
            LazyVStack {
                CommentHeaderView(viewModel: viewModel)

                Button {
                    viewModel.retry(id: id)
                } label: {
                    ReloadView()
                }
                .padding(.top)

                if let kids = viewModel.newsItem?.kids,
                   kids.count > 0
                {
                    ForEach(kids.prefix(visibleCommentCount), id: \.self) { commentId in
                        CommentView(id: commentId)
                            .padding(.leading)
                    }

                    if visibleCommentCount < kids.count {
                        Button("More") {
                            visibleCommentCount = min(visibleCommentCount + Constants.batchSize, kids.count)
                        }
                        .padding()
                    }
                }
            }
            .padding([.top, .trailing])
        }
        .refreshable {
            viewModel.retry(id: id)
        }
        .onAppear {
             viewModel.fetch(id: id)
        }
    }
}

#Preview {
    CommentContainerView(id: 1)
    .frame(width: 300, height: 500)
}
