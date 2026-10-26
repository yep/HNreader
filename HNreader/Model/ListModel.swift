//
//  ListViewModel.swift
//  HNreader
//

import Foundation

@Observable class ListModel: BaseModel {
    var newsItemIDs: [Int] = []
    private let feedType: FeedType

    init(feedType: FeedType) {
        self.feedType = feedType
    }
    
    func fetchNewsItems(forceReload: Bool = false) {
        if !forceReload && newsItemIDs.count > 0 {
            return
        }
        
        newsItemIDs = []
        fetch(url: URL(string: "https://hacker-news.firebaseio.com/v0/\(feedType.rawValue)stories.json"), cachePolicy: .reloadRevalidatingCacheData, completion: { data in
            if let newsItemIDs = try? JSONDecoder().decode([Int].self, from: data) {
                self.newsItemIDs = newsItemIDs
            }
        })
    }
}
