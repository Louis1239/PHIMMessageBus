//
//  PHIMMessageRegistry.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/14.
// 消息注册中心

import UIKit

class PHIMMessageRegistry {
    
    static let shared = PHIMMessageRegistry()
    
    /// messageKey -> MessageType
    private var map: [String: PHIMMessageProtocol.Type] = [:]
    
    /// 线程安全锁
    private let lock = NSLock()
    
    private init() {}
    
    
    /// 注册消息
    func register(_ types: [PHIMMessageProtocol.Type]) {
        lock.lock()
        defer { lock.unlock() }
        
        for type in types {
            let key = type.messageKey
            
            if map[key] != nil {
                print("⚠️ 重复注册 messageKey: \(key)")
            }
            
            map[key] = type
        }
    }
    
    
    /// 获取消息类型
    func type(for key: String) -> PHIMMessageProtocol.Type? {
        lock.lock()
        defer { lock.unlock() }
        
        return map[key]
    }
}
