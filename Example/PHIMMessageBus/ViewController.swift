//
//  ViewController.swift
//  PHIMMessageBus
//
//  Created by Louis1239 on 04/14/2026.
//  Copyright (c) 2026 Louis1239. All rights reserved.
//

import UIKit
import PHIMMessageBus

class ViewController: UIViewController {
//    {"content":{"homeScore":2,"statusId":2,"awayScore":4,"matchTiming":"第一节07:24","scheduleId":3916567},"type":60016}
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        addIMObserver()
    }

    private func addIMObserver() {
        PHIMCenter.shared.addHandler(self, for: [
            PHExampleMessage.self
        ])
    }
    
    
    private func setupView() {
        // 发送按钮
        let sendButton = UIButton(type: .system)
        sendButton.setTitle("发送消息", for: .normal)
        sendButton.addTarget(self, action: #selector(sendMessage), for: .touchUpInside)
        view.addSubview(sendButton)
        sendButton.translatesAutoresizingMaskIntoConstraints = false
        sendButton.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        sendButton.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
    }
    
    
    @objc
    private func sendMessage() {
        let rawContent = "{\"content\":{\"homeScore\":2,\"statusId\":2,\"awayScore\":4,\"matchTiming\":\"第一节07:24\",\"scheduleId\":3916567},\"type\":60016}"
        
        let message = PHExmapleIMRawMessage(rawContent: rawContent, sessionId: "1", sessionType: .chatroom)
        PHIMCenter.shared.dispatch([
            message
        ])
    }
    

}

extension ViewController: PHIMHandlerProtocol {
    func handle(_ message: PHIMMessageBus.PHIMMessageContainer) {
        if let msg = message.body as? PHExampleMessage {
            print("收到消息:\(msg)")
        }
    }
    
    
}
