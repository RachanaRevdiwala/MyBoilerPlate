//  SignUpVC.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 11/04/22.
//

import UIKit
import Foundation

class SignUpVC: UITableViewController {
    
    @IBOutlet private var btnBack: UIButton!
    @IBOutlet private var lblRegistration: UILabel!
    @IBOutlet private var lblTitle: UILabel!
    @IBOutlet private var lblSubTitle: UILabel!
    @IBOutlet private var lblValidate: UILabel!
    @IBOutlet private var txtFPhoneNumber: DesignableUITextField!
    @IBOutlet private var txtFPassword: DesignableUITextField!
    @IBOutlet private var txtFRepeatePassword: DesignableUITextField!
    @IBOutlet private var btnHidePassword: UIButton!
    @IBOutlet private var btnHideRepeatePassword: UIButton!
    @IBOutlet private var btnSignup: UIButton!
    @IBOutlet private var btnCheckBox: UIButton!
    @IBOutlet private var lblOrLoginWith: UILabel!
    @IBOutlet private var btnGoogle: UIButton!
    @IBOutlet private var btnFacebook: UIButton!
    @IBOutlet private var btnApple: UIButton!
    @IBOutlet private var lblTermsAndCond: UILabel!
    @IBOutlet private var viewNavigation: UIView!
    var iconClick = true
    var isIconClick = true
    var checkBox = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setPlaceholderProperties()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        insertTopView()
    }
    func setPlaceholderProperties() {
        txtFPhoneNumber.placeholder = "login_place_holder_txt_phone".localized()
        txtFPassword.placeholder = "login_place_holder_txt_pass".localized()
        txtFRepeatePassword.placeholder = "login_place_holder_txt_confirm_pass".localized()
        txtFPhoneNumber.setPlaceHolderTextColor(.labelClr)
        txtFPassword.setPlaceHolderTextColor(.labelClr)
        txtFRepeatePassword.setPlaceHolderTextColor(.labelClr)
    }
    func insertTopView() {
        viewNavigation.frame = CGRect(x: 0, y: 0, width: tableView.frame.size.width + 4, height: 100)
        viewNavigation.tag = 102
        navigationController?.view.addSubview(viewNavigation)
    }
    func unValidate(lbl: UILabel, view: UIView) {
        view.layer.borderColor = UIColor.red.cgColor
        view.layer.borderWidth = 1.0
        lblValidate.textColor = .red
        lblValidate.font = UIFont.systemFont(ofSize: 14)
        lblValidate.isHidden = false
    }
    @IBAction private func btnTappedBack(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction private func btnTappedHidePassword(_ sender: UIButton) {
        if iconClick {
            txtFPassword.isSecureTextEntry = false
            btnHidePassword.setImage(UIImage(named: "eyeIcon"), for: .normal)
        } else {
            txtFPassword.isSecureTextEntry = true
            btnHidePassword.setImage(UIImage(named: "closeEyeIcon"), for: .normal)
        }
        iconClick.toggle()
    }
    @IBAction private func btnTappedHideRepeatePassword(_ sender: UIButton) {
        if isIconClick {
            txtFRepeatePassword.isSecureTextEntry = false
            btnHideRepeatePassword.setImage(UIImage(named: "eyeIcon"), for: .normal)
        } else {
            txtFRepeatePassword.isSecureTextEntry = true
            btnHideRepeatePassword.setImage(UIImage(named: "closeEyeIcon"), for: .normal)
        }
        isIconClick.toggle()
    }
    @IBAction private func btnCheckBoxTermsPrivacy(_ sender: UIButton) {
        if sender.isSelected {
            checkBox = true
        } else {
            checkBox = false
        }
        sender.isSelected.toggle()
    }
    @IBAction private func btnTappedSignUp(_ sender: UIButton) {
        if (txtFPhoneNumber.text?.isEmpty)! {
            txtFPhoneNumber.shakeTextField()
//            lblValidate.text = "login_place_holder_txt_phone".localized()
        } else if (txtFPassword.text?.isEmpty)! {
            txtFPassword.shakeTextField()
//            lblValidate.text = "login_place_holder_txt_pass".localized()
        } else if !(txtFPassword.text!.isValidPassword()) {
            txtFPassword.shakeTextField()
//            lblValidate.text = "login_alert_valid_pass".localized()
        } else if (txtFRepeatePassword.text?.isEmpty)! {
            txtFRepeatePassword.shakeTextField()
//            lblValidate.text = "login_place_holder_txt_repeat_pass".localized()
        } else if txtFPassword.text != txtFRepeatePassword.text {
//            lblValidate.text = "login_alert_temp_pass_contain".localized()
        } else if !checkBox {
            lblValidate.isHidden = false
            lblValidate.textColor = .red
            lblValidate.font = UIFont.systemFont(ofSize: 14)
            lblValidate.text = "login_alert_terms_conditions".localized()
        } else {
            guard let objToLogin = StoryBoard.login().instantiateViewController(withIdentifier: "VerifyAccountVC")
                    as? VerifyAccountVC else { return }
            self.navigationController?.pushViewController(objToLogin, animated: true)
        }
    }
}
