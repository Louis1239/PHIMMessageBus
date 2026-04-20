//
//  PHIMCenter.swift
//  ObjectMapper
//
//  Created by Louis on 2026/4/15.
// IM消息中心

import UIKit

public class PHIMCenter {
    
    public static let shared = PHIMCenter()
    /// 获取消息key的Provider
    private var keyProvider:PHIMMessageKeyProvider = PHIMDefaultKeyProvider()
    
    private let registry = PHIMMessageRegistry.shared
    private let dispatcher = PHIMDispatchCenter.shared
    
    private init() {}
    
    
    /// 设置消息key的Provider
    public func setKeyProvider(_ provider:PHIMMessageKeyProvider) {
        keyProvider = provider
    }
    
    /// 设置 消息解析工厂
    public func setModelFactory(_ factory:PHIMMessageModelFactory) {
        dispatcher.setupModelFactory(factory)
    }
    
    /// 注册消息信息提取器（用户处理特殊消息）
    /// - Parameters:
    ///   - parser: 消息信息提取器
    ///   - key: 消息 key
    public func registerParser(_ parser: PHIMMessageBodyParser, for key: String) {
        dispatcher.registerParser(parser, for: key)
    }
    
    /// 设置知否打印日志
    public func setPrintLog(_ printLog:Bool) {
        PHIMMessageLog.isEnabled = printLog
    }

}

extension PHIMCenter {
    
    
    //MARK: 消息监听/移除
    
    /// 添加消息监听
    /// - Parameters:
    ///   - handler: 消息处理器
    ///   - types: 消息类型
    public func addHandler(
        _ handler: PHIMHandlerProtocol,
        for types: [PHIMMessageProtocol.Type]
    ) {
        // 注册消息
        registry.register(types)
        // 添加监听消息
        dispatcher.addHandler(handler, for: types)
        PHIMMessageLog.log("\(handler) 监听\(types)")
    }
    
    /// 移除 handler
    public func removeHandler(_ handler: PHIMHandlerProtocol) {
        dispatcher.removeHandler(handler)
    }
    

    
    //MARK: 消息分发
    
    /// 分发消息
    public func dispatch(_ messages: [PHIMRawMessage]) {
        for message in messages {
            guard let text = message.rawContent,
                  let dict = text.ph_im_jsonDict() else {
                return
            }
            /// 1. 获取 messageKey
            guard let key = keyProvider.messageKey(from: dict) else {
                PHIMMessageLog.log("❌ 无法解析 messageKey")
                return
            }
            
            
            
            /// 2. 找到对应 Model 类型
            guard let modelType = PHIMMessageRegistry.shared.type(for: key) else {
                PHIMMessageLog.log("❌ 无法找到对应 Model 类型")
                return
            }
            dispatcher.handle(message, modelType: modelType)
        }
    }
    
   
}
