//
//  CodeStepViewModel.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 23/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct CodeStepViewModel:IBaseViewModel {
    
    let disposeBag = DisposeBag()
    
    let passwordRecoveryRepository = PasswordRecoveryRepository()
    
    let showProgress = Variable<Bool>(false)
    let showMessage = Variable<String?>(nil)
    
    let finalizeStep = Variable<Bool>(false)
    
    func validateRecoveryCode(recoveryId:String, recoveryCode:String) {
        
        if !recoveryCode.isEmpty {
            
            self.showProgress.value = true
            
            passwordRecoveryRepository.validateRecoveryCode(recoveryToken: recoveryId, recoveryCode: recoveryCode).subscribe() {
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
        else {
            self.showMessage.value = "Complete todos los campos"
        }
        
    }
    
}
