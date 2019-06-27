//
//  ApiService.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 19/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import Moya
import ObjectMapper

enum ApiService {
    
    case sendRequest(request:Request)
    case sendContact(contact:Contact)
    case validateLogin(username:String, password:String)
    case requestRecoveryCode(username:String)
    case validateRecoveryCode(token:String, recoveryCode:String)
    case resetPassword(token:String, newPassword:String, confirmPassword:String)
    case changePassword(newPassword:String, confirmPassword:String)
    case closeSession()
    case thereIsPasswordUpdate()
    case sendUserLocation(latitude:Double, longitude:Double)
    case getObjectiveInformation()
    case isWorkInitialized()
    case initializeWork()
    case finalizeWork()
    
    case getStatuses()
    case getReportDetail(date:String, dni:String, status:Int)
    case getWeeksByAmount(amountId:Int)
    case getFee(amountId:Int, weekId:Int)
    
}

enum APiEnvironment {
    case development
    case production
}

struct NetworkManager {
    static let environment = APiEnvironment.development
}

extension ApiService:TargetType {
    
    var environmentBaseURL:String {
        switch NetworkManager.environment {
        case .development:
            return "http://negociosbaz.pe/cambapi/api/"

        case .production:
            return "http://negociosbaz.pe/cambapi/api/"
        }
    }
    
    var baseURL: URL {
        return URL(string: environmentBaseURL)!
    }
    
    var path: String {
        switch self {
        case .sendRequest:
            return "buro/validate"
        case .sendContact:
            return "cambaceo/save"
        case .validateLogin:
            return "access/login"
        case .requestRecoveryCode:
            return "access/recoveryPassword"
        case .validateRecoveryCode:
            return "access/validateRecoveryCode"
        case .resetPassword:
            return "access/resetPassword"
        case .changePassword:
            return "access/changePassword"
        case .closeSession:
            return "access/signout"
        case .thereIsPasswordUpdate:
            return "access/mustChangePassword"
        case .sendUserLocation:
            return "location/send"
        case .getObjectiveInformation:
            return "cambaceo/getObjectiveInfo"
        case .isWorkInitialized:
            return "cambaceo/isWorkInitialize"
        case .initializeWork:
            return "cambaceo/initializeWork"
        case .finalizeWork:
            return "cambaceo/finalizeWork"
        case .getStatuses:
            return "cambaceo/getSolicitudeStatus"
        case .getReportDetail:
            return "cambaceo/getReportDetailByASF"
        case .getWeeksByAmount:
            return "cambaceo/getWeeksByAmount"
        case .getFee:
            return "cambaceo/getFee"
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .thereIsPasswordUpdate,
             .isWorkInitialized,
             .getObjectiveInformation,
             .getStatuses,
             .getReportDetail,
             .getWeeksByAmount,
             .getFee :
            return .get
        default:
            return .post
        }
    }
    
    var sampleData: Data {
        return Data()
    }
    
    var task: Task {
        switch self {
        case .sendRequest(let request):
            return .requestParameters(parameters: request.toJSON(), encoding: URLEncoding.httpBody)
        case .sendContact(let contact):
            return .requestParameters(parameters: contact.toJSON(), encoding: URLEncoding.httpBody)
        case .validateLogin(let username, let password):
            return .requestParameters(parameters: ["username" : username, "password" : password], encoding: URLEncoding.httpBody)
        case .requestRecoveryCode(let username):
            return .requestParameters(parameters: ["username" : username], encoding: URLEncoding.httpBody)
        case .validateRecoveryCode(let token, let recoveryCode):
            return .requestParameters(parameters: ["token" : token, "recoveryCode" : recoveryCode], encoding: URLEncoding.httpBody)
        case .resetPassword(let token, let newPassword, let confirmPassword):
            return .requestParameters(parameters: ["token" : token, "newPassword" : newPassword, "confirmPassword" : confirmPassword], encoding: URLEncoding.httpBody)
        case .changePassword(let newPassword, let confirmPassword):
            return .requestParameters(parameters: ["newPassword" : newPassword, "confirmPassword" : confirmPassword], encoding: URLEncoding.httpBody)
        case .sendUserLocation(let latitude, let longitude):
            return .requestParameters(parameters: ["latitude" : latitude.description, "longitude" : longitude.description], encoding: URLEncoding.httpBody)
        case .getReportDetail(let date, let dni, let status):
            return .requestParameters(parameters: ["date" : date, "dni" : dni, "status" : status], encoding: URLEncoding.default)
        case .getWeeksByAmount(let amountId):
            return .requestParameters(parameters: ["amount" : amountId], encoding: URLEncoding.default)
        case .getFee(let amountId, let weekId):
            return .requestParameters(parameters: ["amount" : amountId, "week" : weekId], encoding: URLEncoding.default)
        
        default:
            return .requestPlain
        }
    }
    
    var headers: [String : String]? {
        
        let defaults = UserDefaults.standard
        
        if let token = defaults.string(forKey: Constants.Session.KEY_TOKEN) {
            return ["Auth-Token" : token]
        }
        
        return ["Auth-Token" : ""]
    }
    
    
}
