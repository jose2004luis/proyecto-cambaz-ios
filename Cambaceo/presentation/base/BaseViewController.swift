//
//  BaseViewController.swift
//  Quikmart
//
//  Created by Kenny Huaman on 7/11/17.
//  Copyright © 2017 quiklab. All rights reserved.
//

import UIKit
import JGProgressHUD
import Toaster
import RxSwift
import RxCocoa

class BaseViewController: UIViewController {
    
    let disposeBag = DisposeBag()
    
    let hud = JGProgressHUD(style: .dark)
    var baseViewModel: IBaseViewModel?
    
    func set(viewModel: IBaseViewModel){
        baseViewModel = viewModel
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //customizeNavigationBar()
        
        // Do any additional setup after loading the view.
        
        baseViewModel?.showProgress.asObservable().subscribe(onNext: {
            $0 ? self.showProgress() : self.hideProgres()
        }).disposed(by: disposeBag)
        
        baseViewModel?.showMessage.asObservable().subscribe(onNext: {
            if let message = $0 {
                if message.count > 0 {
                    self.showInfoMessage(message: message)
                }
            }
        }).disposed(by: disposeBag)
        
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        addObserver()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        removeObserver()
    }
    
    func addObserver() {
        
    }
    
    func removeObserver() {
        
    }
    
    /*func customizeNavigationBar() {
        
        if let navigationBar = self.navigationController?.navigationBar {
            
            let attrs = [
                NSAttributedStringKey.foregroundColor: Utils.hexStringToUIColor(hex: "#FFFFFF"),
                NSAttributedStringKey.font: UIFont(name: "Arial-BoldMT", size: 13)!
            ]
            
            navigationBar.titleTextAttributes =  attrs
            
            let btn2 = UIButton(type: .custom)
            btn2.setImage(UIImage(named: "ic_logo"), for: .normal)
            btn2.frame = CGRect(x: 0, y: 0, width:   navigationBar.frame.height - 25, height: navigationBar.frame.height - 20)
            
            let item2 = UIBarButtonItem(customView: btn2 )
            self.navigationItem.rightBarButtonItem = item2
            
        }
        
    }*/

}

extension BaseViewController: IBaseView {
    
    func showProgress() {
        print("Showing Progress -----")
        
        hud.show(in: self.view)
    }
    
    func hideProgres() {
        print("----Hidding Progress")
        
        hud.dismiss()
    }
    
    func showInfoMessage(message: String) {
        print("Info Message: \(message)")
        
        Toast(text: message, duration: Delay.long).show()
    }
    
    func showWarningMessage(message: String) {
        print("Warning Message: \(message)")
        
        Toast(text: message, duration: Delay.long).show()
    }
    
    func showErrorMessage(message: String) {
        print("Error Message: \(message)")
        
        Toast(text: message, duration: Delay.long).show()
    }
    
}
