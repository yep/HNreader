//
//  NewsListView.swift
//  HNreader
//

import SwiftUI

struct ListView: View {
    private enum Constants {
        static let batchSize = 20
    }

    @State var viewModel: ListModel
    @State private var visibleItemCount = Constants.batchSize

    var body: some View {
        ScrollViewReader { proxy in
            List {
                Button {
                    reload()
                } label: {
                    ReloadView()
                }
                
                ForEach(viewModel.newsItemIDs.prefix(visibleItemCount), id: \.self) { id in
                    NavigationLink(destination: CommentContainerView(id: id)) {
                        ListItemView(id: id)
                    }
                }

                if visibleItemCount < viewModel.newsItemIDs.count {
                    Button("More") {
                        visibleItemCount = min(
                            visibleItemCount + Constants.batchSize,
                            viewModel.newsItemIDs.count
                        )
                    }
                }
            }
            .refreshable {
                reload()
            }
        }
        .onAppear {
            viewModel.fetchNewsItems()
        }
    }
    
    private func reload() {
        visibleItemCount = Constants.batchSize
        viewModel.fetchNewsItems(forceReload: true)
    }
}

#Preview {
    ListView(viewModel: ListModel(feedType: .top))
    .frame(width: 300, height: 500)
}
