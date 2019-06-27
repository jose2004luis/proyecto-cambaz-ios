//
//  TracingViewController.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 13/08/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit
import ActionSheetPicker_3_0

class TracingViewController: BaseViewController {
    
    let viewModel = TracingViewModel()
    
    @IBOutlet weak var btnDate: UIButton!
    @IBOutlet weak var btnStatus: UIButton!
    @IBOutlet weak var edtDni: UITextField!
    @IBOutlet weak var tblTrace: UITableView!
    
    var data = ["Hola","como","estas"]
    
    override func viewDidLoad() {
        set(viewModel: viewModel)
        super.viewDidLoad()
        
        viewModel.traces.asObservable().bind(to: tblTrace.rx.items(cellIdentifier: TracingViewCell.Identifier, cellType: TracingViewCell.self)) {
            row, trace, cell in
            cell.configureWith(trace: trace)
            }.disposed(by: disposeBag)
        
        btnDate.rx.tap.subscribe(onNext: {
            print("ActionSheet")
            ActionSheetDatePicker.show(withTitle: "Fecha", datePickerMode: .date, selectedDate: Date.init(), doneBlock: {
                action, param1, param2 in
                print(param1)
                print(param2)
                print("done block")
            }, cancel: nil, origin: self.btnDate)
        }).disposed(by: disposeBag)
        
        btnStatus.rx.tap.subscribe(onNext: {
            ActionSheetCustomPicker.show(withTitle: "Estatus", delegate: self, showCancelButton: true, origin: self.btnStatus, initialSelections: [1])
        }).disposed(by: disposeBag)
        
        
        viewModel.getStatuses()
        
    }

}

extension TracingViewController : ActionSheetCustomPickerDelegate {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return data.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return data[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        print("selected: \(row)")
    }
    
}
