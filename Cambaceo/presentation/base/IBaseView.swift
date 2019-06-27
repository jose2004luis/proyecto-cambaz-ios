//
//  IBaseView.swift
//  Quikmart
//
//  Created by Kenny Huaman on 7/11/17.
//  Copyright © 2017 quiklab. All rights reserved.
//

import Foundation

protocol IBaseView: NSObjectProtocol {
    
    func showProgress()
    func hideProgres()
    
    func showInfoMessage(message: String)
    func showWarningMessage(message: String)
    func showErrorMessage(message: String)
    
}
