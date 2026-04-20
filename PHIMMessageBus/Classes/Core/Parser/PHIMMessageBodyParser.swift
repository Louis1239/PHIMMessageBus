//
//  PHIMMessageBodyParser.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/16.
//

import Foundation


public protocol PHIMMessageBodyParser {
    /// 解析消息体
    func parseBody(from rawDict: [String: Any]) -> [String: Any]?
}
