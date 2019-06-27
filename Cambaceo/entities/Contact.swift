//
//  Contact.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import ObjectMapper

struct Contact:Mappable {
    
    static let NEW = 0
    static let NOT_SENT = -1
    static let SENT = 1
    
    var phone:String?
    var cellphone:String?
    var email:String?
    var latitude:Double?
    var longitude:Double?
    var sent:Int?
    var observation:String?
    var taskCode:String?
    
    init(){
        
    }
    
    init?(map: Map) {
        
    }
    
    mutating func mapping(map: Map) {
        phone <- map["phone"]
        cellphone <- map["cellphone"]
        email <- map["email"]
        latitude <- map["latitude"]
        longitude <- map["longitude"]
        observation <- map["observation"]
        taskCode <- map["taskCode"]
    }
    
}
