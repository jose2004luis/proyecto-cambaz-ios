//
//  SessionRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 12/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

/*struct SessionError : LocalizedError {
    var errorDescription:String?
    
    init(_ errorDescription:String) {
        self.errorDescription = errorDescription
    }
}*/

struct SessionRepository {
    
    func getSession() -> Session? {
        
        var session: Session?
        
        let defaults = UserDefaults.standard
        
        if let token = defaults.string(forKey: Constants.Session.KEY_TOKEN),
            let username = defaults.string(forKey: Constants.Session.KEY_USERNAME) {
            
            session = Session()
            session!.token = token
            session!.userName = username
            
        }
        
        return session
    }
    
    func saveSession(session:Session) {
        let defaults = UserDefaults.standard
        defaults.set(session.token, forKey: Constants.Session.KEY_TOKEN)
        defaults.set(session.userName, forKey: Constants.Session.KEY_USERNAME)
    }
    
    func clearSession() -> GenericResponse {
        let defaults = UserDefaults.standard
        
        defaults.set(nil, forKey: Constants.Session.KEY_TOKEN)
        defaults.set(nil, forKey: Constants.Session.KEY_USERNAME)
        
        var genericResponse = GenericResponse()
        genericResponse.code = GenericResponse.RESULT_OK
        
        return genericResponse
    }
    
    func save(taskCode:String) {
        let defaults = UserDefaults.standard
        defaults.set(taskCode, forKey: Constants.General.KEY_TASK_CODE)
    }
    
    func getTaskCode() -> String? {
        let defaults = UserDefaults.standard
        
        if let taskCode = defaults.string(forKey: Constants.General.KEY_TASK_CODE) {
            return taskCode
        }
        else{
            return nil
        }
    }
    
}
