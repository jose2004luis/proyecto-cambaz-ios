//
//  PasswordStepViewModel.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 23/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct PasswordStepViewModel:IBaseViewModel {
    
    let disposeBag = DisposeBag()
    
    let passwordRecoveryRepository = PasswordRecoveryRepository()
    
    let showProgress = Variable<Bool>(false)
    let showMessage = Variable<String?>(nil)
    
    let finalizeStep = Variable<Bool>(false)
    
    func updatePassword(recoveryId:String, newPassword:String, confirmPassword:String) {
        
        if newPassword.isEmpty || confirmPassword.isEmpty {
            showMessage.value = "Complete todos los campos"
            return
        }
        
        if newPassword != confirmPassword {
            showMessage.value = "Las contraseñas deben ser iguales"
            return
        }
        
        self.showProgress.value = true
        
        passwordRecoveryRepository.resetPassword(recoveryToken: recoveryId, newPassword: newPassword, confirmPassword: confirmPassword).subscribe() {
            event in
            
            switch event {
            case .success(let genericResponse):
                
                if genericResponse.code == GenericResponse.RESULT_OK {
                    self.finalizeStep.value = true
                }
                
                self.showMessage.value = genericResponse.message
                
            case .error(let error):
                print(error.localizedDescription)
            }
            
            self.showProgress.value = false
            
        }.disposed(by: disposeBag)
        
    }
    
}
