//
//  UserRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift
import Moya

struct UserRepository {
    
    func validateCredentials(username:String, password:String) -> Single<GenericResponse> {
        return ApiUtils.request(.validateLogin(username: username, password: password), GenericResponse.self)
    }
    
    func closeSession() -> Single<GenericResponse> {
        return ApiUtils.request(.closeSession(), GenericResponse.self)
    }
    
}
