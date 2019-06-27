//
//  PasswordRecoveryDelegate.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 23/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation

protocol PasswordRecoveryDelegate {
    
    func onEmailStepFinish(email:String, recoveryId:String)
    func onRecoveryCodeStepFinish(recoveryId:String)
    func onPasswordChangeFinish()
    
}
