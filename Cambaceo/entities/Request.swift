//
//  Request.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import ObjectMapper

struct Request:Mappable {
    
    var dni:String?
    var monthlyIncome:String?
    var verifiableIncome:Bool?
    var latitude:Double?
    var longitude:Double?
    
    init(dni:String, monthlyIncome:String) {
        self.dni = dni
        self.monthlyIncome = monthlyIncome
        self.verifiableIncome = true
    }
    
    init?(map: Map) {
        
    }
    
    mutating func mapping(map: Map) {
        dni <- map["dni"]
        monthlyIncome <- map["monthlyIncome"]
        verifiableIncome <- map["verifiableIncome"]
        latitude <- map["latitude"]
        longitude <- map["longitude"]
    }
    
    /*init(map: Mapper) throws {
        dni = map.optionalFrom("dni")
        monthlyIncome = map.optionalFrom("monthlyIncome")
    }*/
    
}
