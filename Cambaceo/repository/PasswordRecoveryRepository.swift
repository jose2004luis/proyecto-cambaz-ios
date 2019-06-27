//
//  PasswordRecoveryRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct PasswordRecoveryRepository {
    
    func requestRecoveryCode(username:String) -> Single<GenericResponse> {
        return ApiUtils.request(.requestRecoveryCode(username:username), GenericResponse.self)
    }
    
    func validateRecoveryCode(recoveryToken:String, recoveryCode:String) -> Single<GenericResponse> {
        return ApiUtils.request(.validateRecoveryCode(token:recoveryToken, recoveryCode:recoveryCode), GenericResponse.self)
    }
    
    func resetPassword(recoveryToken:String, newPassword:String, confirmPassword:String) -> Single<GenericResponse> {
        return ApiUtils.request(.resetPassword(token:recoveryToken, newPassword:newPassword, confirmPassword:confirmPassword), GenericResponse.self)
    }
    
    func changePassword(newPassword:String, confirmPassword:String) -> Single<GenericResponse> {
        return ApiUtils.request(.changePassword(newPassword:newPassword, confirmPassword:confirmPassword), GenericResponse.self)
    }
    
    func validateThereIsPasswordChange() -> Single<GenericResponse2> {
        return ApiUtils.request(.thereIsPasswordUpdate(), GenericResponse2.self)
    }
    
}
