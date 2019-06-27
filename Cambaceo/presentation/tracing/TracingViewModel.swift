//
//  TracingViewModel.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 15/08/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct TracingViewModel:IBaseViewModel {
    
    let disposeBag = DisposeBag()
    
    var showProgress = Variable<Bool>(false)
    var showMessage = Variable<String?>(nil)
    
    let traceRepository = TraceRepository()
    
    let traces = Variable([Trace]())
    let statuses = Variable([Status2]())
    
    
    func getStatuses() {
        
        self.traceRepository.getStatusesList().subscribe() {
            event in
            
            switch event {
            case .success(let statuses):
                self.statuses.value = statuses
            case .error(let error):
                print(error.localizedDescription)
            }
            
        }.disposed(by: disposeBag)
        
    }
    
}
