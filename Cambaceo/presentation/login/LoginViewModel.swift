//
//  LoginViewModel.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 19/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct LoginViewModel:IBaseViewModel {
    
    let disposeBag = DisposeBag()
    let showProgress = Variable<Bool>(false)
    let showMessage = Variable<String?>(nil)
    
    let userRepository = UserRepository()
    let sessionRepository = SessionRepository()
    
    let loginOk = Variable(false)
    
    func validateLogin(username:String, password:String) {
        
        showProgress.value = true
        
        userRepository.validateCredentials(username: username, password: password)
            .subscribe {
                event in
                    
                    switch event {
                        case .success(let genericResponse):
                        
                            if genericResponse.code == GenericResponse.RESULT_OK {
                                self.loginOk.value = true
                                
                                var session = Session()
                                session.userName = username
                                session.token = genericResponse.data as? String
                                
                                self.sessionRepository.saveSession(session: session)
                            }
                            
                            self.showMessage.value = genericResponse.message
                        
                        case .error(let error):
                            self.showMessage.value = error.localizedDescription
                    }
                    
                    self.showProgress.value = false
                
        }.disposed(by: disposeBag)
    }
    
}
