//
//  PHExampleKeyProvider.swift
//  PHIMMessageBus_Example
//
//  Created by Louis on 2026/4/20.
//  Copyright © 2026 CocoaPods. All rights reserved.
//

import UIKit
import PHIMMessageBus

class PHExampleKeyProvider: PHIMMessageKeyProvider {

    public init() {}
    
    public func messageKey(from dict: [String : Any]) -> String? {
        let type = dict["type"] as? Int
        if type == nil {
            return nil
        }
        return "\(type!)"
    }
    
}
