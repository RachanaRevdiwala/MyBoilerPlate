//  ForgotVC.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 11/04/22.
//
import UIKit
class ForgotVC: UIViewController {
    
    @IBOutlet private var btnBack: UIButton!
    @IBOutlet private var viewForBackBtn: UIView!
    @IBOutlet private var lblTitle: UILabel!
    @IBOutlet private var lblSubTitle: UILabel!
    @IBOutlet private var lblStreangthPhoneNumber: UILabel!
    @IBOutlet private var txtFPhoneNumber: DesignableUITextField!
    @IBOutlet private var btnResetPassword: UIButton!
    @IBOutlet private var lblResend: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        txtFPhoneNumber.placeholder = "login_place_holder_txt_phone".localized()
        txtFPhoneNumber.setPlaceHolderTextColor(.labelClr)
    }
    @IBAction private func btnBack(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction private func btnTappedResetPass(_ sender: UIButton) {
        lblStreangthPhoneNumber.isHidden = true
        if (txtFPhoneNumber.text?.isEmpty)! {
            txtFPhoneNumber.shakeTextField()
        } else {
            guard let objToSetPassVC = StoryBoard.login().instantiateViewController(withIdentifier: "SetNewPasswordVC")
                    as? SetNewPasswordVC else { return }
            self.navigationController?.pushViewController(objToSetPassVC, animated: true)
        }
    }
}
