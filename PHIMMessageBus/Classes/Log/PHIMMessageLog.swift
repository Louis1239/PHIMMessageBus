//
//  PHIMMessageLog.swift
//  PHIMMessageBus
//
//  Created by Louis on 2026/4/17.
//

import UIKit

public class PHIMMessageLog: NSObject {
    
    /// 是否开启日志
    static var isEnabled: Bool = false
    
    /// 日志前缀
    private static let prefix = "📡 [PHIMMessageBus]"
    
    /// 打印日志
    public static func log(
        _ message: String,
        file: String = #file,
        function: String = #function,
        line: Int = #line
    ) {
        guard isEnabled else { return }
        
        let fileName = (file as NSString).lastPathComponent
        
        print("\(prefix) [\(fileName):\(line)] \(function) → \(message)")
    }

}
