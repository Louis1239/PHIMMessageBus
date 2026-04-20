//
//  PHIMMessageContainer.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/14.
// “通用信息 + 业务模型”

import UIKit

public class PHIMMessageContainer {
    /// 消息唯一标识（用于分发）
    public let messageKey: String
    
    /// 会话ID
    public let sessionId: String
    
    /// 会话类型
    public let sessionType: PHIMSessionType
    
    /// 消息发送者（可选）
    public let senderId: String?
    
    /// 时间戳（可选）
    public let timestamp: TimeInterval?
    
    /// 原始数据（完整 JSON）
    public let rawDict: [String: Any]
    
    /// 解析后的业务模型（核心）
    public let body: PHIMMessageProtocol?
    
    public init(
        messageKey: String,
        sessionId: String,
        sessionType: PHIMSessionType,
        senderId: String?,
        timestamp: TimeInterval?,
        rawDict: [String: Any],
        body: PHIMMessageProtocol?
    ) {
        self.messageKey = messageKey
        self.sessionId = sessionId
        self.sessionType = sessionType
        self.senderId = senderId
        self.timestamp = timestamp
        self.rawDict = rawDict
        self.body = body
    }
}
