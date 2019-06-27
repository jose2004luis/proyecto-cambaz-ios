//
//  ResponseViewController.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 6/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit

class ResponseViewController: BaseViewController {

    let viewModel = ResponseViewModel()
    
    @IBOutlet weak var txtDni: UILabel!
    @IBOutlet weak var txtName: UILabel!
    @IBOutlet weak var txtStatNormal: UILabel!
    @IBOutlet weak var txtStatPotential: UILabel!
    @IBOutlet weak var txtStatDeficient: UILabel!
    @IBOutlet weak var txtStatDoubtful: UILabel!
    @IBOutlet weak var txtStatLost: UILabel!
    @IBOutlet weak var txtStatResult: UILabel!
    @IBOutlet weak var txtStatBanks: UILabel!
    
    @IBOutlet weak var txtContactName: UITextField!
    @IBOutlet weak var txtContactLastname: UITextField!
    @IBOutlet weak var txtLoanAmount: UITextField!
    @IBOutlet weak var txtPhone: UITextField!
    @IBOutlet weak var txtCellphone: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtObservation: UITextField!
    @IBOutlet weak var btnSendContact: UIButton!
    @IBOutlet weak var btnLoanAmount: UIButton!
    @IBOutlet weak var btnWeek: UIButton!
    @IBOutlet weak var btnFee: UIButton!
    
    @IBOutlet weak var stkAmount1: UIStackView!
    @IBOutlet weak var stkAmount2: UIStackView!
    
    var response:Response?
    
    override func viewDidLoad() {
        set(viewModel: viewModel)
        super.viewDidLoad()
        
        btnSendContact.rx.tap.subscribe(onNext: {
            self.sendContact()
        }).disposed(by: disposeBag)
        
        viewModel.contactSent.asObservable().subscribe(onNext:{
            if $0 {
                self.actionAfterContactSent()
            }
        }).disposed(by: disposeBag)
        
        viewModel.sendLaterDialog.asObservable().subscribe(onNext: {
            if $0 {
                self.showSendLaterDialog()
            }
        }).disposed(by: disposeBag)

        initialize()
        show(response: response)
    }
    
    func initialize() {
        setupReachability()
    }
    
    func showSendLaterDialog() {
        
        let alert = UIAlertController(title: "Sin conexion a internet", message: "¿Desea reintentar o enviar luego?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Reintentar", style: .default, handler: {
            action in
            self.sendContact()
        }))
        alert.addAction(UIAlertAction(title: "Enviar luego", style: .default, handler: {
            action in
            self.sendContactLater()
        }))
        
        self.present(alert, animated: true)
        
    }
    
    func sendContactLater() {
        var contact = Contact()
        contact.phone = txtPhone.text ?? ""
        contact.email = txtEmail.text ?? ""
        
        viewModel.sendContactLater(contact: contact)
    }
    
    func setupReachability() {
        
        let reachable = try! DefaultReachabilityService.init()
        
        reachable.reachability.subscribe {
            event in
            
            switch (event) {
            case let .next(status):
                print("network is \(status)")
                //if !reachable._reachability.isReachable {
                if reachable._reachability.connection != .none {
                    self.viewModel.internetConnectionError.value = false
                }
                else {
                    self.viewModel.internetConnectionError.value = true
                }
            default:
                self.viewModel.internetConnectionError.value = true
                break
            }
            
        }.disposed(by: disposeBag)
        
    }
    
    func show(response:Response?) {
        if let _response = response {
            txtDni.text = _response.dni
            txtName.text = _response.fullname
            txtStatNormal.text = _response.normal?.description
            txtStatPotential.text = _response.potential?.description
            txtStatDeficient.text = _response.deficient?.description
            txtStatLost.text = _response.lost?.description
            txtStatBanks.text = _response.bankNumbers?.description
            txtStatDoubtful.text = _response.doubtful?.description
            txtStatResult.text = _response.result?.description
        }
    }
    
    func sendContact() {
        var contact = Contact()
        contact.phone = txtPhone.text ?? ""
        contact.email = txtEmail.text ?? ""
        contact.cellphone = txtCellphone.text ?? ""
        contact.observation = txtObservation.text ?? ""
        self.viewModel.send(_contact: contact)
    }
    
    func actionAfterContactSent() {
        self.navigationController?.popViewController(animated: true)
    }

}
