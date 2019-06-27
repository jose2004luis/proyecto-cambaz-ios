//
//  ResponseViewModel.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 22/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct ResponseViewModel:IBaseViewModel {
    
    let disposeBag = DisposeBag()
    
    var showProgress = Variable<Bool>(false)
    var showMessage = Variable<String?>(nil)
    
    let requestRepository = RequestRepository()
    let contactRepository = ContactRepository()
    let gpsRepository = GpsRepository()
    let sessionRepository = SessionRepository()
    
    let contactSent = Variable<Bool>(false)
    let internetConnectionError = Variable<Bool>(false)
    let sendLaterDialog = Variable<Bool>(false)
    
    func send(_contact:Contact) {
        
        if !_contact.phone!.isEmpty && !_contact.email!.isEmpty && !_contact.cellphone!.isEmpty {
            
            if internetConnectionError.value {
                
                sendLaterDialog.value = true
                
            }
            else {
                
                self.showProgress.value = true
                
                //Mutable
                var contact = _contact
                
                if let location = gpsRepository.getLocationdata() {
                    contact.latitude = location.latitude
                    contact.longitude = location.longitude
                }
                
                if let taskCode = sessionRepository.getTaskCode() {
                    contact.taskCode = taskCode
                }
                
                requestRepository.sendContact(contact: contact).subscribe {
                    event in
                    
                    switch event {
                    case .success(let genericResponse):
                        
                        self.contactSent.value = genericResponse.code == GenericResponse.RESULT_OK
                        self.showMessage.value = genericResponse.message
                        
                    case .error(let error):
                        self.showMessage.value = error.localizedDescription
                    }
                    
                    self.showProgress.value = false
                    
                    }.disposed(by: disposeBag)
                
            }
            
        }
        else {
            self.showMessage.value = "Complete todos los campos"
        }
        
    }
    
    func sendContactLater(contact:Contact) {
        
        showProgress.value = true
        
        contactRepository.create(contact: contact)
        contactSent.value = true
        
        showProgress.value = false
    }
    
}
