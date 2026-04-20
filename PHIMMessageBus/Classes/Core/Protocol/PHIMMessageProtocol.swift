//
//  PHIMMessageProtocol.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/14.
// 消息协议，用于解析消息内容

import Foundation
import ObjectMapper

public protocol PHIMMessageProtocol {
    
    /// 消息唯一标识（用于分发）
    static var messageKey: String { get }
    
    /// 从 JSON 哪个字段解析（默认 content）
    static var parsePath: [String]? { get }
}

extension PHIMMessageProtocol {
    public static var parsePath: [String]? {
        return ["content"]
    }
}
