//
//  PHExmapleIMRawMessage.swift
//  PHIMMessageBus_Example
//
//  Created by Louis on 2026/4/20.
//  Copyright © 2026 CocoaPods. All rights reserved.
//

import UIKit
import PHIMMessageBus

class PHExmapleIMRawMessage: PHIMRawMessage {
    let rawContent: String?
    
    let sessionId: String
    
    let sessionType: PHIMMessageBus.PHIMSessionType
    
    init(
        rawContent: String?,
        sessionId: String,
        sessionType: PHIMMessageBus.PHIMSessionType
    ) {
        self.rawContent = rawContent
        self.sessionId = sessionId
        self.sessionType = sessionType
    }
    

}
