//
//  BaseViewModel.swift
//  HNreader
//

import Foundation
import OSLog

@Observable @MainActor class BaseModel {
    internal var error: String?

    func fetch(url: URL?, cachePolicy: NSURLRequest.CachePolicy, completion: @escaping @MainActor (Data) -> Void) {
        guard let url else {
            return
        }

        error = nil
        var request = URLRequest(url: url)
        request.cachePolicy = cachePolicy

        let dataTask = URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            Task { @MainActor [weak self] in
                guard let self else { return }
                guard error == nil else {
                    self.error = error?.localizedDescription ?? "Request failed"
                    Logger.shared.log(level: .default, "\(self.error ?? "Request failed")")
                    return
                }
                guard let response = response as? HTTPURLResponse else {
                    self.error = "No HTTP response received"
                    Logger.shared.log(level: .default, "\(self.error ?? "")")
                    return
                }
                guard let data else {
                    self.error = "No HTTP data received"
                    Logger.shared.log(level: .default, "\(self.error ?? "")")
                    return
                }
                guard response.statusCode == 200 else {
                    self.error = "Request failed with status code: \(response.statusCode)"
                    Logger.shared.log(level: .default, "\(self.error ?? "")")
                    return
                }

                completion(data)
            }
        }
        dataTask.resume()
    }
}
