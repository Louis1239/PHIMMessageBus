//
//  PHIMMessageModelFactory.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/16.
//

import Foundation


public protocol PHIMMessageModelFactory {
    
    /// 创建模型
    func createModel(
        type: PHIMMessageProtocol.Type,
        dict: [String: Any]
    ) -> PHIMMessageProtocol?
}



