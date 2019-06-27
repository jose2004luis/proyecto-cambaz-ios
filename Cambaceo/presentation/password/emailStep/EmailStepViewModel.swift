//
//  EmailStepViewModel.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 23/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct EmailStepViewModel:IBaseViewModel {
    
    let disposeBag = DisposeBag()
    
    let passwordRecoveryRepository = PasswordRecoveryRepository()
    
    let showProgress = Variable<Bool>(false)
    let showMessage = Variable<String?>(nil)
    
    let recoveryId = Variable<String?>(nil)
    
    func requestRecoveryCode(email:String) {
        
        if Utils.validateEmailFormat(email: email) {
            
            self.showProgress.value = true
            
            passwordRecoveryRepository.requestRecoveryCode(username: email).subscribe() {
                event in
                
                switch event {
                case .success(let genericResponse):
                    
                    if genericResponse.code == GenericResponse.RESULT_OK {
                        self.recoveryId.value = genericResponse.data as? String
                    }
                    
                    self.showMessage.value = genericResponse.message
                    
                case .error(let error):
                    print(error.localizedDescription)
                }
                
                self.showProgress.value = false
                
            }.disposed(by: disposeBag)
            
        }
        else {
            showMessage.value = "Email invalido"
        }
        
    }
    
}
