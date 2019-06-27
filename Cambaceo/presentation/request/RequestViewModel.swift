//
//  RequestViewModel.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 22/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift
import SwiftyJSON
import CoreLocation

struct RequestViewModel:IBaseViewModel {
    
    let disposeBag = DisposeBag()
    let requestRepository = RequestRepository()
    let workRepository = WorkRepository()
    let userRepository = UserRepository()
    let sessionRepository = SessionRepository()
    let informationRepository = InformationRepository()
    let passwordRecoveryRepository = PasswordRecoveryRepository()
    let contactRepository = ContactRepository()
    let gpsRepository = GpsRepository()
    
    var showProgress = Variable<Bool>(false)
    var showMessage = Variable<String?>(nil)
    
    let response = Variable<Response?>(nil)
    let sessionClosed = Variable<Bool>(false)
    let objectiveInformation = Variable<Objective?>(nil)
    let mustInitializeWork = Variable<Bool>(false)
    let mustChangePassword = Variable<Bool>(false)
    let notSentContactBadge = Variable<Int>(0)
    
    func validateAndSendRequest(_request: Request) {
        
        if !_request.dni!.isEmpty && !_request.monthlyIncome!.isEmpty {
            
            self.showProgress.value = true
            
            //Mutable
            var request = _request
            
            if let location = gpsRepository.getLocationdata() {
                request.latitude = location.latitude
                request.longitude = location.longitude
            }
            
            requestRepository.sendRequest(request: request).subscribe {
                event in
                
                switch event {
                case .success(let genericResponse):
                    
                    if genericResponse.code == GenericResponse.RESULT_OK {
                        let responseJson = JSON(genericResponse.data as Any)
                        let response:Response = Response(JSONString: responseJson.description)!
                        
                        if let taskCode = response.taskCode {
                            self.sessionRepository.save(taskCode: taskCode)
                        }
                        
                        self.response.value = response
                    }
                    
                    self.showMessage.value = genericResponse.message
                    
                case .error(let error):
                    self.showMessage.value = error.localizedDescription
                }
                
                self.showProgress.value = false
                
                }.disposed(by: disposeBag)
            
        }
        else {
            self.showMessage.value = "Complete todos los campos"
        }
        
    }
    
    func checkWorkIsInitialized() {
        self.showProgress.value = true
        
        workRepository.isWorkInitialized().subscribe() {
            event in
            
            switch event {
            case .success(let genericResponse2):
                
                if genericResponse2.code == GenericResponse.RESULT_OK {
                    if let data =  genericResponse2.data {
                        if !data {
                            self.mustInitializeWork.value = true
                        }
                    }
                }
                
                self.showMessage.value = genericResponse2.message
                
            case .error(let error):
                    print(error.localizedDescription)
            }
            
            self.showProgress.value = false
        }.disposed(by: disposeBag)
    }
    
    func checkNotSentContacts() {
        notSentContactBadge.value = contactRepository.getNotSentContactList().count
    }
    
    func checkThereIsPaswordChange() {
        self.showProgress.value = true
        
        passwordRecoveryRepository.validateThereIsPasswordChange().subscribe() {
            event in
            
            switch event {
            case .success(let genericResponse2):
                
                if genericResponse2.code == GenericResponse.RESULT_OK {
                    if let data = genericResponse2.data {
                        if data {
                            self.mustChangePassword.value = true
                        }
                    }
                }
                
            case .error(let error):
                print(error.localizedDescription)
            }
            
            self.showProgress.value = false
            
        }.disposed(by: disposeBag)
    }
    
    func finalizeWork() {
        self.showProgress.value = true
        
        workRepository.finalizeWork().subscribe() {
            event in
            switch event {
            case .success(let genericResponse):
                
                self.showMessage.value = genericResponse.message
                
            case .error(let error):
                self.showMessage.value = error.localizedDescription
            }
            
            self.showProgress.value = false
            
        }.disposed(by: disposeBag)
        
    }
    
    func closeSession() {
        self.showProgress.value = true
        
        userRepository.closeSession().subscribe() {
            event in
            switch event {
            case .success(let genericResponse):
                
                if genericResponse.code == GenericResponse.RESULT_OK {
                    self.sessionRepository.clearSession()
                    self.sessionClosed.value = true
                }
                
                self.showMessage.value = genericResponse.message
                
            case .error(let error):
                print(error.localizedDescription)
            }
            
            self.showProgress.value = false
            
            }.disposed(by: disposeBag)
    }
    
    func getObjectiveInformation() {
        self.showProgress.value = true
        
        informationRepository.getObjective().subscribe() {
            event in
            
            switch event {
            case .success(let objective):
                self.objectiveInformation.value = objective
            case .error(let error):
                print(error.localizedDescription)
            }
            
            self.showProgress.value = false
            
        }.disposed(by: disposeBag)
    }
    
    func sendLocation(location:CLLocation) {
        gpsRepository.sendLocation(location: location)
    }
    
    func saveLocation(location:CLLocation) {
        gpsRepository.saveLocationData(location: location)
    }
    
    func sendPendingContacts() {
        
        if contactRepository.getNotSentContactList().count > 0 {
            
            // submit a task to the queue for background execution
            DispatchQueue.global(qos: .background).async {
                
                let contactDaos = self.contactRepository.getNotSentContactList()
                let contactDao = contactDaos[0]
                
                //for contactDao in contactDaos {
                    self.requestRepository.sendContact(contact: contactDao.toContact()).subscribe() {
                        event in
                        
                        switch event {
                        case .success(let genericResponse):
                            if genericResponse.code == GenericResponse.RESULT_OK {
                                contactDao.sent = Contact.SENT
                                
                                if self.contactRepository.update(contactDao: contactDao) {
                                    print("contact se actualizo como ENVIADO")
                                    if self.contactRepository.delete(contactDao: contactDao) {
                                        print("contact removido")
                                        
                                        self.sendPendingContacts()
                                    }
                                }
                                
                                self.checkNotSentContacts()
                            }
                            else {
                                print("No se guardo en servidor:  \(genericResponse.message ?? "")")
                            }
                        case .error(let error):
                            print(error.localizedDescription)
                        }
                        
                    }.disposed(by: self.disposeBag)
                //}
                
            }
            
        }
        else {
            print("No hay mas pendientes")
        }
        
    }
    
}
