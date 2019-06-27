//
//  Status2.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 15/08/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import ObjectMapper

struct Status2:Mappable {
    
    var id:Int?
    var value:String?
    
    init?(map: Map) {
        
    }
    
    mutating func mapping(map: Map) {
        id <- map["id"]
        value <- map["value"]
    }
    
}
