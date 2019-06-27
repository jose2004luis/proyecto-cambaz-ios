//
//  RequestRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift
import Moya

struct RequestRepository {
    
    func sendRequest(request:Request) -> Single<GenericResponse>  {
        return ApiUtils.request(.sendRequest(request: request), GenericResponse.self)
    }
    
    func sendContact(contact:Contact) -> Single<GenericResponse> {
        return ApiUtils.request(.sendContact(contact: contact), GenericResponse.self)
    }
    
}
