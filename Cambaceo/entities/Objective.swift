//
//  Objective.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 15/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import ObjectMapper

struct Objective:Mappable {
    
    var objective:Double?
    var progress:Double?
    var qualified:Int?
    var notQualified:Int?
    
    init?(map: Map) {
        
    }
    
    mutating func mapping(map: Map) {
        objective <- map["objective"]
        progress <- map["progress"]
        qualified <- map["apt"]
        notQualified <- map["notApt"]
    }
    
}
