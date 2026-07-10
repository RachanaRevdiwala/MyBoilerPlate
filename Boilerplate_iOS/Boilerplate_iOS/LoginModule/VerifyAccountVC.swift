//  VerifyAccountVC.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 11/04/22.
//

import UIKit
import DPOTPView

class VerifyAccountVC: UIViewController {
    @IBOutlet private weak var btnBack: UIButton!
    @IBOutlet private weak var lblRegistration: UILabel!
    @IBOutlet private weak var lblTitle: UILabel!
    @IBOutlet private weak var lblSubTitle: UILabel!
    @IBOutlet private weak var txtFieldOtp: DPOTPView!
    @IBOutlet private weak var lblResendCode: UILabel!
    @IBOutlet private weak var lblValidate: UILabel!
    @IBOutlet private weak var timerLbl: UILabel!
    @IBOutlet private weak var btnVerifyAccount: UIButton!
    var countValue = 60
    var resendTimer = Timer()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        txtFieldOtp.fontTextField = UIFont.systemFont(ofSize: 28)
        txtFieldOtp.cornerRadiusTextField = 8.0
        txtFieldOtp.dismissOnLastEntry = true
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        removeView()
    }
    func removeView() {
        if let foundView = navigationController?.view.viewWithTag(102) {
            foundView.removeFromSuperview()
        }
    }
    @objc func updateTimer() {
        if countValue > 0 {
            countValue -= 1
            print(countValue)
            if countValue < 10 {
                timerLbl.text = "(0\(countValue) sec)"
            } else {
                timerLbl.text = "(\(countValue) sec)"
            }
        } else {
            resendTimer.invalidate()
            print("call your api")
            countValue = 60
            lblResendCode.isUserInteractionEnabled = true
        }
    }
    @IBAction private func btnTappedBack(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction private func btnVerifyAccount(_ sender: UIButton) {
        lblValidate.isHidden = true
        lblValidate.textColor = .clear
        if !txtFieldOtp.validate() {
            lblValidate.textColor = .red
            lblValidate.text = "login_module_incorrect_code".localized()
            lblValidate.isHidden = false
        } else {
            // redirect to home screen
        }
    }
}
