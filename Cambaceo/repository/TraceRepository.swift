//
//  TraceRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 15/08/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct TraceRepository {
    
    func getStatusesList() -> Single<[Status2]> {
        return ApiUtils.requestList(.getStatuses(), Status2.self)
    }
    
    func getTraceList(date:String, dni:String, status:Int) -> Single<[Trace]> {
        return ApiUtils.requestList(.getReportDetail(date: date, dni: dni, status: status), Trace.self)
    }
    
}
