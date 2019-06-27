//
//  Response.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import ObjectMapper

struct Response:Mappable {
    
    var dni:String?
    var fullname:String?
    var normal:Double?
    var potential:Double?
    var deficient:Double?
    var doubtful:Double?
    var lost:Double?
    var bankNumbers:Double?
    var isApt:Int?
    var result:String?
    var taskCode:String?
    var amounts:[Amount]?
    
    init?(map: Map) {
        
    }
    
    mutating func mapping(map: Map) {
        dni <- map["dni"]
        fullname <- map["fullName"]
        normal <- map["normal"]
        potential <- map["potential"]
        deficient <- map["deficient"]
        doubtful <- map["doubtful"]
        lost <- map["lost"]
        bankNumbers <- map["bankNumbers"]
        isApt <- map["isApt"]
        result <- map["result"]
        taskCode <- map["taskCode"]
        amounts <- map["amounts"]
    }
    
}
