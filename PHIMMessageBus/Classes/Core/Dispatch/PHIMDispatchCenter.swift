//
//  PHIMDispatchCenter.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/15.
// 消息分发中心

import UIKit

public class PHIMDispatchCenter {
    
    static let shared = PHIMDispatchCenter()
    
    /// messageKey -> handlers（弱引用）
    private var handlerMap: [String: NSHashTable<AnyObject>] = [:]
    /// messageKey -> parser(消息解析对象)
    private var parserMap: [String: PHIMMessageBodyParser] = [:]
    private let defaultParser = RootParser()
    private var modelFactory:PHIMMessageModelFactory?
    
    private let lock = NSLock()
    
    private init() {}
    
    
    //MARK: 注册消息信息提取器
    /// 注册消息信息提取器
    /// - Parameters:
    ///   - parser: 消息解析器
    ///   - key: 消息 key
    func registerParser(_ parser: PHIMMessageBodyParser, for key: String) {
        parserMap[key] = parser
    }
    
    /// 更新解析工厂
    func setupModelFactory(_ factory: PHIMMessageModelFactory) {
        modelFactory = factory
    }
    
    
    //MARK: 分发消息
    
    
    /// 处理
    /// - Parameters:
    ///   - raw: 原始消息
    ///   - modelType: 消息模型
    func handle(_ raw: PHIMRawMessage,modelType: PHIMMessageProtocol.Type) {
        
        // 1.获取消息
        guard let text = raw.rawContent,
              let dict = text.ph_im_jsonDict() else {
            return
        }
        var body: PHIMMessageProtocol?
        
        //2. 解析 Model
        var targetDict: [String: Any]?
        var parser:PHIMMessageBodyParser?
        if let customParser = parserMap[modelType.messageKey] {
            // 走自定义
            parser = customParser
        } else if let path = modelType.parsePath {
            // 走那个key
            parser = KeyPathParser(path)
        } else {
            parser = defaultParser
        }
        PHIMMessageLog.log("当前消息提取器：\(parser)")
        targetDict = parser?.parseBody(from: dict)
        
        if let targetDict = targetDict {
            if modelFactory == nil {
                PHIMMessageLog.log("❎ 请注册消息解析工厂")
            }
            body = modelFactory?.createModel(type: modelType, dict: targetDict)
        } else {
            PHIMMessageLog.log("❎ 消息提取失败")
        }
        
        
        // 3. 构建 Container
        let container = PHIMMessageContainer(
            messageKey: modelType.messageKey,
            sessionId: raw.sessionId,
            sessionType: raw.sessionType,
            senderId: dict["uid"] as? String,
            timestamp: dict["time"] as? TimeInterval,
            rawDict: dict,
            body: body
        )
        
        /// 4. 分发
        dispatch(container)
    }
    
    /// 分发
    private func dispatch(_ container: PHIMMessageContainer) {
        
        lock.lock()
        let table = handlerMap[container.messageKey]
        let handlers = table?.allObjects.compactMap { $0 as? PHIMHandlerProtocol } ?? []
        PHIMMessageLog.log("分发消息：\(container.messageKey)给\(handlers)")
        lock.unlock()
        
        for handler in handlers {
            if Thread.isMainThread {
                handler.handle(container)
            } else {
                DispatchQueue.main.async {
                    handler.handle(container)
                }
            }
        }
    }
    
    
    
    //MARK: 设置监听/移除监听
    
    /// 添加消息监听
    /// - Parameters:
    ///   - handler: 消息处理器
    ///   - types: 消息类型
    func addHandler(
        _ handler: PHIMHandlerProtocol,
        for types: [PHIMMessageProtocol.Type]
    ) {
        lock.lock()
        defer { lock.unlock() }
        for type in types {
            let key = type.messageKey
            
            let table = handlerMap[key] ?? NSHashTable.weakObjects()
            table.add(handler)
            handlerMap[key] = table
        }
    }
    
    
    /// 移除消息监听
    /// - Parameter handler: 消息处理器
    func removeHandler(_ handler: PHIMHandlerProtocol) {
        lock.lock()
        defer { lock.unlock() }
        
        for (_, table) in handlerMap {
            table.remove(handler)
        }
    }
    
    
    
}
