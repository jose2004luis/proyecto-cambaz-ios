//
//  LoginViewController.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 6/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift


class LoginViewController: BaseViewController {

    @IBOutlet weak var txtUsername: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var btnLogin: UIButton!
    @IBOutlet weak var btnforgottenPassword: UIButton!
    
    let viewModel = LoginViewModel()
    
    override func viewDidLoad() {
        set(viewModel: viewModel)
        super.viewDidLoad()

        txtUsername.keyboardToolbar.doneBarButton.setTarget(self, action: #selector(doneButtonClicked))

        
        btnLogin.rx.tap.subscribe(onNext: {
            self.validateLogin()
        }).disposed(by: disposeBag)
        
        btnforgottenPassword.rx.tap.subscribe(onNext: {
            self.showRecoveryPassword()
        }).disposed(by: disposeBag)
        
        viewModel.loginOk.asObservable().subscribe(
            onNext: {
                $0 ? self.goToMain() : nil
        }).disposed(by: disposeBag)
        
    }

    @objc func doneButtonClicked(_ textField: UITextField) {
        
        print("done click ")
    }

    func validateLogin() {
        self.viewModel.validateLogin(username: self.txtUsername.text ?? "", password: self.txtPassword.text ?? "")
    }
    
    func showRecoveryPassword() {
        self.performSegue(withIdentifier: "goToRecoveryPassword", sender: nil)
    }
    
    func goToMain() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let requestViewController = storyboard.instantiateViewController(withIdentifier: "RequestViewController")
        
        self.navigationController?.setViewControllers([requestViewController], animated: true)
    }
    
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.destination is EmailStepViewController
        {
            let vc = segue.destination as? EmailStepViewController
            vc?.delegate = self
        }
        
    }
    
}

extension LoginViewController:PasswordRecoveryDelegate {
    
    func onEmailStepFinish(email: String, recoveryId: String) {
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let viewController = storyboard.instantiateViewController(withIdentifier: "CodeStepViewController") as! CodeStepViewController
        
        viewController.delegate = self
        viewController.recoveryId = recoveryId
        
        self.navigationController?.pushViewController(viewController, animated: false)
        
    }
    
    func onRecoveryCodeStepFinish(recoveryId: String) {
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let viewController = storyboard.instantiateViewController(withIdentifier: "PasswordStepViewController") as! PasswordStepViewController
        
        viewController.delegate = self
        viewController.recoveryId = recoveryId
        
        self.navigationController?.pushViewController(viewController, animated: false)
    }
    
    func onPasswordChangeFinish() {
        
    }
    
}
