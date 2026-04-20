//
//  PHExampleMessage.swift
//  PHIMMessageBus_Example
//
//  Created by Louis on 2026/4/20.
//  Copyright © 2026 CocoaPods. All rights reserved.
//

import UIKit
import PHIMMessageBus
import ObjectMapper

class PHExampleMessage: PHIMMessageProtocol,Mappable {
//    {"content":{"homeScore":2,"statusId":2,"awayScore":4,"matchTiming":"第一节07:24","scheduleId":3916567},"type":60016}
    
    static var messageKey: String {
        return "60016"
    }
    
    static var parsePath: [String] {
        return ["content"]
    }
    
    var homeScore: Int?
    var statusId: Int?
    var awayScore: Int?
    var matchTiming: String?
    var scheduleId: Int?
    
    required init?(map: Map) {}
    
    func mapping(map: Map) {
        homeScore <- map["homeScore"]
        statusId <- map["statusId"]
        awayScore <- map["awayScore"]
        matchTiming <- map["matchTiming"]
        scheduleId <- map["scheduleId"]
    }
    

}
