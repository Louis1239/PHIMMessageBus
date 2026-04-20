//
//  RootParser.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/16.
//

import UIKit

/// 直接解析整个数据
class RootParser: PHIMMessageBodyParser {
    func parseBody(from rawDict: [String : Any]) -> [String : Any]? {
        return rawDict
    }
}
