//
//  RequestViewController.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 6/03/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit
import Toaster
import CoreLocation

class RequestViewController: BaseViewController {
    
    @IBOutlet weak var txtDni: UITextField!
    @IBOutlet weak var txtMonthlyIncome: UITextField!
    @IBOutlet weak var btnSendRequest: UIButton!
    @IBOutlet weak var lblObjective: UILabel!
    @IBOutlet weak var lblProgress: UILabel!
    @IBOutlet weak var btnMenu: UIBarButtonItem!
    @IBOutlet weak var btnSendToCloud: BadgeBarButtonItem!
    @IBOutlet weak var lblQualifiedCount: UILabel!
    @IBOutlet weak var lblNotQualifiedCount: UILabel!
    
    let viewModel = RequestViewModel()
    let locationManager = CLLocationManager()
    
    var response:Response?
    
    override func viewDidLoad() {
        set(viewModel: viewModel)
        super.viewDidLoad()
        
        btnSendRequest.rx.tap.subscribe(onNext: {
            self.sendRequest()
        }).disposed(by: disposeBag)
        
        btnMenu.rx.tap.subscribe(onNext: {
            self.showMenu()
        }).disposed(by: disposeBag)
        
        btnSendToCloud.rx.tap.subscribe(onNext: {
            self.sendPendingContacts()
        }).disposed(by: disposeBag)
        
        viewModel.response.asObservable().subscribe(onNext: {
            if let response = $0 {
                self.show(response)
            }
        }).disposed(by: disposeBag)
        
        viewModel.sessionClosed.asObservable().subscribe(onNext: {
            if $0 {
                self.showLoginAfterSessionClosed()
            }
        }).disposed(by: disposeBag)
        
        viewModel.objectiveInformation.asObservable().subscribe(onNext: {
            if let objective = $0 {
                self.show(objective: objective)
            }
        }).disposed(by: disposeBag)
        
        viewModel.mustInitializeWork.asObservable().subscribe(onNext: {
            if $0 {
                self.showInitializeWorkDialog()
            }
        }).disposed(by: disposeBag)
        
        viewModel.mustChangePassword.asObservable().subscribe(onNext: {
            if $0 {
                self.showPasswordChangeView()
            }
        }).disposed(by: disposeBag)
        
        viewModel.notSentContactBadge.asObservable().subscribe(onNext: {
            self.showNotSentBadge(number: $0)
        }).disposed(by: disposeBag)
        
        initialize()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("viewWillAppear")
        viewModel.checkNotSentContacts()
    }
    
    func initialize() {
        //viewModel.getObjectiveInformation()
        viewModel.checkWorkIsInitialized()
        //viewModel.checkThereIsPaswordChange()
        
        locationManager.delegate = self
        
        initializeLocation()
    }
    
    func initializeLocation() {
        
        if CLLocationManager.authorizationStatus() == .notDetermined {
            locationManager.requestAlwaysAuthorization()
            return
        }
        
        locationManager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        locationManager.distanceFilter = 100.0  // In meters.
        locationManager.startUpdatingLocation()
    }
    
    func sendRequest() {
        let request = Request(dni: self.txtDni.text ?? "", monthlyIncome: self.txtMonthlyIncome.text ?? "")
        self.viewModel.validateAndSendRequest(_request: request)
    }
    
    func show(_ response:Response) {
        self.response = response
        self.performSegue(withIdentifier: "goToResponse", sender: nil)
    }
    
    func showNotSentBadge(number:Int) {
        btnSendToCloud.badgeNumber = number
    }
    
    func showMenu() {
        let menu = UIAlertController(title: "MENU", message: nil, preferredStyle: .actionSheet)
        
        menu.addAction(UIAlertAction(title: "Finalizar trabajo", style: .default, handler: {
            action in
            self.showFinalizeWorkDialog()
        }))
        
        menu.addAction(UIAlertAction(title: "Cerrar session", style: .default, handler: {
            action in
            self.showCloseSessionDialog()
        }))
        
        menu.addAction(UIAlertAction(title: "CANCELAR", style: .cancel, handler: nil))
        
        self.present(menu, animated: true)
    }
    
    func sendPendingContacts() {
        let alert = UIAlertController(title: "Enviar pendientes", message: "¿Esta seguro que desea enviar todos los pendientes?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "SI", style: .default, handler: {
            action in
            self.viewModel.sendPendingContacts()
        }))
        alert.addAction(UIAlertAction(title: "NO", style: .cancel, handler: nil))
        
        self.present(alert, animated: true)
    }
    
    func showCloseSessionDialog() {
        let alert = UIAlertController(title: "Cerrar sesion", message: "¿Esta seguro que desea cerrar la sesion?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "SI", style: .default, handler: {
            action in
            self.viewModel.closeSession()
        }))
        alert.addAction(UIAlertAction(title: "NO", style: .cancel, handler: nil))
        
        self.present(alert, animated: true)
    }
    
    func showInitializeWorkDialog() {
        let alert = UIAlertController(title: "INICIAR TRABAJO", message: "Debes iniciar el dia de trabajo", preferredStyle: .alert)
        self.present(alert, animated: true)
    }
    
    func showFinalizeWorkDialog() {
        let alert = UIAlertController(title: "INICIAR TRABAJO", message: "¿Esta seguro que desea dar por terminado el dia de trabajo?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "SI", style: .default, handler: {
            action in
            self.viewModel.finalizeWork()
        }))
        alert.addAction(UIAlertAction(title: "NO", style: .cancel, handler: nil))
        
        self.present(alert, animated: true)
    }
    
    func showPasswordChangeView() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let viewController = storyboard.instantiateViewController(withIdentifier: "PasswordViewController")
        
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    func showLoginAfterSessionClosed() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let loginViewController = storyboard.instantiateViewController(withIdentifier: "LoginViewController")
        
        self.navigationController?.setViewControllers([loginViewController], animated: true)
    }
    
    func show(objective:Objective) {
        lblObjective.text = objective.objective?.description
        lblProgress.text = objective.progress?.description
        lblQualifiedCount.text = objective.qualified?.description
        lblNotQualifiedCount.text = objective.notQualified?.description
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.destination is ResponseViewController
        {
            let vc = segue.destination as? ResponseViewController
            vc?.response = self.response
        }
        
    }
    
}
    

extension RequestViewController:CLLocationManagerDelegate {
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        print("location update")
        
        if let lastLocation = locations.last {
            viewModel.saveLocation(location: lastLocation)
             print(lastLocation)
        }
        
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        print("MainVM", "authorization did change")
        
        switch status {
        case .authorizedAlways:
            print("authorizedAlways")
            initializeLocation()
            break
        case .authorizedWhenInUse:
            print("authorizedWhenInUse")
            initializeLocation()
            break
        case .notDetermined:
            print("notDetermined")
            initializeLocation()
            break
        case .restricted:
            print("restricted")
            initializeLocation()
            break
        case .denied:
            print("denied")
            initializeLocation()
            break
        }
        
    }
    
}








    /*var locations: [CLLocation] = []
    var backgroundLocations: [CLLocation] = []
    
    var logger = LocationLogger()
    
    var appDelegate = {
        return UIApplication.shared.delegate as! AppDelegate
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        startTracking()
    }
    
    func startTracking() {
        //drawRegions()
        appDelegate().backgroundLocationManager.start() { [unowned self] result in
            if case let .Success(location) = result {
                self.updateBackgroundLocation(location: location)
            }
        }
        
        
        appDelegate().locationManager.manager(for: .always, completion: { result in
            if case let .Success(manager) = result {
                manager.startUpdatingLocation(isHeadingEnabled: false) { [weak self] result in
                    if case let .Success(locationHeading) = result, let location = locationHeading.location {
                        self?.updateLocation(location: location)
                    }
                }
            }
        })
        
    }
    
    func updateBackgroundLocation(location: CLLocation) {
        backgroundLocations.append(location)
        logger.writeLocationToFile(location: location)
    }
    
    func updateLocation(location: CLLocation) {
        locations.append(location)
        print("Lat: \(location.coordinate.latitude), Lng: \(location.coordinate.longitude)")
        Toast(text: "Lat: \(location.coordinate.latitude), Lng: \(location.coordinate.longitude)", duration: Delay.long).show()
    }*/

//}
