//
//  PHIMDefaultKeyProvider.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/16.
//

import UIKit

public class PHIMDefaultKeyProvider: PHIMMessageKeyProvider {
    public init() {}
    
    public func messageKey(from dict: [String: Any]) -> String? {
        return dict["type"] as? String
    }
}
