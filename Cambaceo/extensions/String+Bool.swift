//
//  String+Bool.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 23/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation

extension String {
    
    func toBool() -> Bool {
        switch self {
        case "true", "TRUE", "True":
            return true
        default:
            return false
        }
    }
    
}
