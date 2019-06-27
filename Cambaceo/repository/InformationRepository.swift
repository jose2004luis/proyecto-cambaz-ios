//
//  InformationRepository.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 15/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import Foundation
import RxSwift

struct InformationRepository {
    
    func getObjective() -> Single<Objective> {
        return ApiUtils.request(.getObjectiveInformation(), Objective.self)
    }
    
}
