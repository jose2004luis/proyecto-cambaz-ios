//
//  TracingViewCell.swift
//  Cambaceo
//
//  Created by Kenny Huaman on 15/08/18.
//  Copyright © 2018 baz. All rights reserved.
//

import UIKit

class TracingViewCell: UITableViewCell {

    
    @IBOutlet weak var lblDni: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var lblPhone: UILabel!
    
    static let Identifier = "TraceCell"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configureWith(trace:Trace) {
        lblDni.text = trace.dni
        lblName.text = trace.fullName
        lblStatus.text = trace.status
        lblPhone.text = trace.phoneNumber
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
