//
//  NewsItemModel.swift
//  HNreader
//

import Foundation
import AuthenticationServices
import OSLog
import UIKit

@Observable class NewsItemModel: BaseModel {
    var feedType: FeedType = .top
    var newsItem: NewsItem?
    var retryCounter: [Int: Int] = [:]
    static var retryCounterMax = 3
    
    func fetch(id: Int, bypassCache: Bool = false) {
        let url = URL(string: "https://hacker-news.firebaseio.com/v0/item/\(id).json")
        fetch(url: url, cachePolicy: bypassCache ? .reloadIgnoringLocalCacheData : .returnCacheDataElseLoad, completion: { data in
            if let newsItem = try? JSONDecoder().decode(NewsItem.self, from: data) {
                self.newsItem = newsItem
                self.retryCounter[id] = nil
            } else {
                Logger.shared.log(level: .default, "decode news item failed: \(String(data: data, encoding: .utf8) ?? "empty")")
                if String(data: data, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines) == "null" {
                    self.error = "News item is no longer available"
                    return
                }

                if let url {
                    URLCache.shared.removeCachedResponse(for: URLRequest(url: url))
                }
                let counter = (self.retryCounter[id] ?? 0) + 1
                self.retryCounter[id] = counter
                if counter < Self.retryCounterMax {
                    self.fetch(id: id, bypassCache: true)
                } else {
                    self.error = "Unable to load news item. Tap to retry."
                    Logger.shared.log(level: .default, "decode news item failed \(Self.retryCounterMax) times, not retrying")
                }
            }
        })
    }

    func retry(id: Int) {
        error = nil
        retryCounter[id] = nil
        fetch(id: id, bypassCache: true)
    }
}
