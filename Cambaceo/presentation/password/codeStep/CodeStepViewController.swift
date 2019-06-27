//
//  CodeStepViewController.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 6/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit

class CodeStepViewController: BaseViewController {

    let viewModel = CodeStepViewModel()
    
    @IBOutlet weak var txtRecoveryCode: UITextField!
    @IBOutlet weak var btnValidateRecoveryCode: UIButton!
    
    var delegate:PasswordRecoveryDelegate?
    var recoveryId:String?
    
    override func viewDidLoad() {
        set(viewModel: viewModel)
        super.viewDidLoad()
        
        btnValidateRecoveryCode.rx.tap.subscribe(onNext: {
            self.sendRecoveryCode()
        }).disposed(by: disposeBag)
        
        
        viewModel.finalizeStep.asObservable().subscribe(onNext: {
            if $0 {
                self.finalizeStep()
            }            
        }).disposed(by: disposeBag)
    }
    
    
    func sendRecoveryCode() {
        viewModel.validateRecoveryCode(recoveryId: recoveryId!, recoveryCode: txtRecoveryCode.text ?? "")
    }
    
    func finalizeStep() {
        self.navigationController?.popViewController(animated: false)
        delegate?.onRecoveryCodeStepFinish(recoveryId: recoveryId!)
    }

}
