//
//  EmailStepViewController.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 6/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit

class EmailStepViewController: BaseViewController {
    
    let viewModel = EmailStepViewModel()
    
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var btnRecoveryCodeRequest: UIButton!
    
    var delegate:PasswordRecoveryDelegate?
    
    override func viewDidLoad() {
        set(viewModel: viewModel)
        super.viewDidLoad()
        
        btnRecoveryCodeRequest.rx.tap.subscribe(onNext: {
            self.requestRecoveryCode()
        }).disposed(by: disposeBag)
        
        
        viewModel.recoveryId.asObservable().subscribe(onNext: {
            if let recoveryId = $0 {
                self.finalizeStep(recoveryId: recoveryId)
            }
        }).disposed(by: disposeBag)
    }
    
    func requestRecoveryCode() {
        viewModel.requestRecoveryCode(email: txtEmail.text ?? "")
    }
    
    func finalizeStep(recoveryId:String) {
        self.navigationController?.popViewController(animated: false)
        self.delegate?.onEmailStepFinish(email: txtEmail.text!, recoveryId: recoveryId)
    }

}
