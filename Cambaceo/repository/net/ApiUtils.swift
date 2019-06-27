//
//  ApiUtils.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 19/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import Moya
import RxSwift
import ObjectMapper
import Moya_ModelMapper
import SwiftyJSON

struct ApiUtils {
    
    static func getProvider() -> MoyaProvider<ApiService> {
        return MoyaProvider<ApiService>()
    }
    
    static func request<T>(_ api:ApiService, _ dump: T.Type) -> Single<T> where T:Mappable{
        
        return Single<T>.create { single in
            MoyaProvider<ApiService>().request(api, completion: {
                result in
                
                switch result {
                case let .success(response):
                    print(response.data.description)
                    let json = JSON(response.data)
                    print(json.description)
                    let obj:T = Mapper<T>().map(JSONString: json.description)!
                    
                    single(.success(obj))
                    
                    
                case let .failure(error):
                    single(.error(error))
                }
                
            })
            
            return Disposables.create()
            
        }
        
    }
    
    static func requestList<T>(_ api:ApiService, _ dump: T.Type) -> Single<[T]> where T:Mappable {
        
        return Single<[T]>.create { single in
            MoyaProvider<ApiService>().request(api, completion: {
                result in
                
                switch result {
                case let .success(response):
                    print(response.data)
                    let json = JSON(response.data)
                    print(json.description)
                    //let obj = Mapper<T>().map(JSONString: json.description)!
                    let obj = [T](JSONString: json.description)!
                    
                    single(.success(obj))
                    
                    
                case let .failure(error):
                    single(.error(error))
                }
                
            })
            
            return Disposables.create()
            
        }
        
    }
    
}
