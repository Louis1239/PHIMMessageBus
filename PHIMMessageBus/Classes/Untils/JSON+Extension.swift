//
//  JSON+Extension.swift
//  ObjectMapper
//
//  Created by Louis on 2026/4/15.
//

import Foundation


public extension String {
    
    func ph_im_jsonDict() -> [String: Any]? {
        guard let data = self.data(using: .utf8) else { return nil }
        return (try? JSONSerialization.jsonObject(with: data)) as? [String: Any]
    }
}


//PHIMMessageBus
//│
//├── Core（核心层 ⭐️）
//│   ├── Dispatch
//│   │   └── PHIMDispatchCenter.swift
//│   │
//│   ├── Protocol
//│   │   ├── PHIMMessageProtocol.swift
//│   │   ├── PHIMHandlerProtocol.swift
//│   │   └── PHIMRawMessage.swift
//│   │
//│   ├── Model
//│   │   └── PHIMMessageContainer.swift
//│
//├── Adapter（适配层）
//│   ├── Mock
//│   │   └── PHMockMessage.swift
//│   │
//│   ├── NIM（可选）
//│   │   └── PHNIMMessageAdapter.swift
//│
//├── Registry（注册中心 ⭐️）
//│   └── PHIMMessageRegistry.swift
//│
//├── Utils
//│   └── JSON+Extension.swift
//│
//└── Demo（演示）
//    └── ChatDemo


//PHIMMessageBus
//│
//├── Core（核心层 ⭐️）
//│   ├── Center
//│   │   └── PHIMCenter.swift
//│   ├── Register
//│   │   └── PHIMMessageRegistry.swift
//│   ├── Dispatch
//│   │   └── PHIMDispatchCenter.swift
//│   │
//│   ├── Protocol
//│   │   ├── PHIMMessageProtocol.swift
//│   │   ├── PHIMHandlerProtocol.swift
//│   │   └── PHIMRawMessage.swift
//│   │
//│   ├── Model
//│   │   └── PHIMMessageContainer.swift
//│   │
//│
//├── Utils
//│   └── JSON+Extension.swift
