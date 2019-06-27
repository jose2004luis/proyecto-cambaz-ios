//
//  WorkRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 15/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct WorkRepository {
    
    func isWorkInitialized() -> Single<GenericResponse2> {
        return ApiUtils.request(.isWorkInitialized(), GenericResponse2.self)
    }
    
    func initializeWork() -> Single<GenericResponse> {
        return ApiUtils.request(.initializeWork(), GenericResponse.self)
    }
    
    func finalizeWork() -> Single<GenericResponse> {
        return ApiUtils.request(.finalizeWork(), GenericResponse.self)
    }
    
}
