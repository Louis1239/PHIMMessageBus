//
//  PHExampleModelFactory.swift
//  PHIMMessageBus_Example
//
//  Created by Louis on 2026/4/20.
//  Copyright © 2026 CocoaPods. All rights reserved.
//

import UIKit
import PHIMMessageBus
import ObjectMapper

class PHExampleModelFactory: PHIMMessageModelFactory {
    
    public init() {}
    
    public func createModel(
        type: PHIMMessageProtocol.Type,
        dict: [String : Any]
    ) -> PHIMMessageProtocol? {
        
        // 1. 判断是否支持 ObjectMapper
        guard let mappableType = type as? Mappable.Type else {
            print("❌ 类型未实现 Mappable:", type)
            return nil
        }
        
        // 2. 创建 Map
        let map = Map(mappingType: .fromJSON, JSON: dict)
        
        // 3. 初始化模型
        guard var object = mappableType.init(map: map) else {
            print("❌ ObjectMapper init 失败:", type)
            return nil
        }
        
        // 4. 执行 mapping
        object.mapping(map: map)
        
        return object as? PHIMMessageProtocol
    }
    

}
