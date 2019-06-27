//
//  IBasePresenter.swift
//  Quikmart
//
//  Created by Kenny Huaman on 7/11/17.
//  Copyright © 2017 quiklab. All rights reserved.
//

import Foundation
import RxSwift

protocol IBaseViewModel {
    
    //indica si se debe mostrar bloqueo de pantalla
    var showProgress:Variable<Bool> { get }
    //Muestra mensajes de informacion en VC
    var showMessage:Variable<String?> { get }
    
    
    
}
