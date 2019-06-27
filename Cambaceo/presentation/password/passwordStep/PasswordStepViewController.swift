//
//  PasswordStepViewController.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 6/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit

class PasswordStepViewController: BaseViewController {

    let viewModel = PasswordStepViewModel()
    
    @IBOutlet weak var txtNewPassword: UITextField!
    @IBOutlet weak var txtConfirmPassword: UITextField!
    @IBOutlet weak var btnUpdatePassword: UIButton!
    
    var delegate:PasswordRecoveryDelegate?
    var recoveryId:String?
    
    override func viewDidLoad() {
        set(viewModel: viewModel)
        super.viewDidLoad()

        btnUpdatePassword.rx.tap.subscribe(onNext: {
            self.updatePassword()
        }).disposed(by: disposeBag)
        
        viewModel.finalizeStep.asObservable().subscribe(onNext: {
            if $0 {
                self.finalizeStep()
            }
        }).disposed(by: disposeBag)
    }
    
    func updatePassword() {
        viewModel.updatePassword(recoveryId: recoveryId!, newPassword: txtNewPassword.text ?? "", confirmPassword: txtConfirmPassword.text ?? "")
    }
    
    func finalizeStep() {
        self.navigationController?.popViewController(animated: true)
        delegate?.onPasswordChangeFinish()
    }

}
