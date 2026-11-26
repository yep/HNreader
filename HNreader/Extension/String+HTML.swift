//
//  Based on stack overflow answer by user "aamirr"
//  https://stackoverflow.com/a/47480859
//  https://stackoverflow.com/users/1244597/aamirr
//

import Foundation

extension String {
    private var htmlAttributedString: NSAttributedString? {
        try? NSAttributedString(data: Data(utf8), options: [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ], documentAttributes: nil)
    }

    var htmlLinks: [String: URL] {
        guard let html = htmlAttributedString,
              let detector = try? NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)
        else {
            return [:]
        }

        var links: [String: URL] = [:]
        html.enumerateAttribute(.link, in: NSRange(location: 0, length: html.length)) { value, range, _ in
            let target: URL
            if let url = value as? URL {
                target = url
            } else if let string = value as? String,
                      let url = URL(string: string)
            {
                target = url
            } else {
                return
            }

            let label = (html.string as NSString).substring(with: range)
            let matches = detector.matches(in: label, range: NSRange(location: 0, length: (label as NSString).length))
            for url in matches.compactMap(\.url) {
                links[url.absoluteString] = target
            }
        }
        return links
    }

    var htmlDecoded: String {
        (htmlAttributedString?.string ?? self)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
