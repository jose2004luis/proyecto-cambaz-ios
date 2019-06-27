//
//  Trace.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 15/08/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import ObjectMapper

struct Trace:Mappable {
    
    var dni:String?
    var name:String?
    var lastName:String?
    var status:String?
    var phoneNumber:String?
    var fullName:String?
    
    init?(map: Map) {
        
    }
    
    mutating func mapping(map: Map) {
        dni <- map["dni"]
        name <- map["name"]
        lastName <- map["lastName"]
        status <- map["status"]
        phoneNumber <- map["phoneNumber"]
        fullName <- map["fullName"]
    }
    
}
