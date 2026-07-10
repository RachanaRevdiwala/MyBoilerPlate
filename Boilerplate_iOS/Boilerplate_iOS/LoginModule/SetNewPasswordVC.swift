//  SetNewPasswordVC.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 11/04/22.
//

import UIKit

class SetNewPasswordVC: UIViewController {
    @IBOutlet private var btnBack: UIButton!
    @IBOutlet private var lblTitle: UILabel!
    @IBOutlet private var lblValidatePass: UILabel!
    @IBOutlet private var btnHidePassword: UIButton!
    @IBOutlet private var btnHideRepeatePassword: UIButton!
    @IBOutlet private var txtFPassword: DesignableUITextField!
    @IBOutlet private var txtFRepeatPassWord: DesignableUITextField!
    var iconClick = true
    var isIconClick = true
    override func viewDidLoad() {
        super.viewDidLoad()
        setPlaceholderProperties()
    }
    func setPlaceholderProperties() {
        txtFPassword.placeholder = "login_place_holder_txt_new_pass".localized()
        txtFRepeatPassWord.placeholder = "login_place_holder_txt_repeat_pass".localized()
        txtFPassword.setPlaceHolderTextColor(.labelClr)
        txtFRepeatPassWord.setPlaceHolderTextColor(.labelClr)
    }
    func unValidate(lbl: UILabel, view: UIView) {
        view.layer.borderColor = UIColor.red.cgColor
        view.layer.borderWidth = 1.0
        lblValidatePass.isHidden = false
        lblValidatePass.textColor = .red
        lblValidatePass.font = UIFont.systemFont(ofSize: 14)
    }
    @IBAction private func btnTappedBack(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction private func btnHidePassword(_ sender: UIButton) {
        if iconClick {
            txtFPassword.isSecureTextEntry = false
            btnHidePassword.setImage(UIImage(named: "eyeIcon"), for: .normal)
        } else {
            txtFPassword.isSecureTextEntry = true
            btnHidePassword.setImage(UIImage(named: "closeEyeIcon"), for: .normal)
        }
        iconClick.toggle()
    }
    
    @IBAction private func btnHideRepeatePassword(_ sender: UIButton) {
        if isIconClick {
            txtFRepeatPassWord.isSecureTextEntry = false
            btnHideRepeatePassword.setImage(UIImage(named: "eyeIcon"), for: .normal)
        } else {
            txtFRepeatPassWord.isSecureTextEntry = true
            btnHideRepeatePassword.setImage(UIImage(named: "closeEyeIcon"), for: .normal)
        }
        isIconClick.toggle()
    }
    @IBAction private func btnTappedResetPass(_ sender: UIButton) {
        lblValidatePass.isHidden = true
        if (txtFPassword.text?.isEmpty)! {
            txtFPassword.shakeTextField()
//            lblValidatePass.text = "login_alert_empty_password".localized()
        } else if !(txtFPassword.text!.isValidPassword()) {
            txtFPassword.shakeTextField()
//            lblValidatePass.text = "login_alert_valid_pass".localized()
        } else if (txtFRepeatPassWord.text?.isEmpty)! {
            txtFRepeatPassWord.shakeTextField()
//            lblValidatePass.text = "login_alert_empty_confirm_password".localized()
        } else if txtFPassword.text != txtFRepeatPassWord.text {
//            lblValidatePass.text = "login_alert_temp_pass_contain".localized()
        } else {
            guard let objToLogin = StoryBoard.login().instantiateViewController(withIdentifier: "LoginVC")
                    as? LoginVC else { return }
            self.navigationController?.pushViewController(objToLogin, animated: true)
        }
    }
}
