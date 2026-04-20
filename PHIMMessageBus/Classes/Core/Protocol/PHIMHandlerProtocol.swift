//
//  PHIMHandlerProtocol.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/14.
// 消息处理协议

import Foundation


public protocol PHIMHandlerProtocol: AnyObject {
    func handle(_ message: PHIMMessageContainer)
}
