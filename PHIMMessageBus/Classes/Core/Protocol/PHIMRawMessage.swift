//
//  PHIMRawMessage.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/14.
// 统一“外部世界”的消息格式

import Foundation


public enum PHIMSessionType {
    /// 单聊
    case p2p
    /// 群聊
    case group
    /// 聊天室
    case chatroom
}


public protocol PHIMRawMessage {
    
    /// 原始消息字符串（JSON）
    var rawContent: String? { get }
    
    /// 会话ID
    var sessionId: String { get }
    
    /// 会话类型
    var sessionType: PHIMSessionType { get }
}
