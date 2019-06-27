//
//  GenericResponse.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import ObjectMapper

struct GenericResponse: Mappable {
    
    static let RESULT_OK = 0
    static let RESULT_ERROR = 1
    
    var code:Int?
    var message:String?
    var data:String?
    
    init() {
        
    }
    
    init?(map: Map) {
        
    }
    
    mutating func mapping(map: Map) {
        code <- map["code"]
        message <- map["message"]
        data <- map["data"]
    }
    
    /*init(map: Mapper) throws {
        //try identifier = map.from("id")
        code = map.optionalFrom("code")
        message = map.optionalFrom("message")
        data = map.optionalFrom("data")
    }*/
    
}
