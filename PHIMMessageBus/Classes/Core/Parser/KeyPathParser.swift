//
//  KeyPathParser.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/16.
//

import UIKit
/// 兼容不同key
class KeyPathParser: PHIMMessageBodyParser {
    let keyPath: [String]
    
    init(_ keyPath: [String]) {
        self.keyPath = keyPath
    }
    
    func parseBody(from rawDict: [String : Any]) -> [String : Any]? {
        var current: Any? = rawDict
        
        for key in keyPath {
            current = (current as? [String: Any])?[key]
        }
        
        return current as? [String: Any]
    }

}
