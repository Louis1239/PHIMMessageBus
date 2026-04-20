//
//  PHIMMessageKeyProvider.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/16.
//

import Foundation


public protocol PHIMMessageKeyProvider {
    /// 从字典中获取消息 key
    func messageKey(from dict: [String: Any]) -> String?
}
