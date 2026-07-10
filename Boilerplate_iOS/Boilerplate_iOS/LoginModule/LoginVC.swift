//  LoginVC.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 11/04/22.
//

import UIKit
class LoginVC: UIViewController {
    @IBOutlet private var lblLogin: UILabel!
    @IBOutlet private var lblSubTitle: UILabel!
    @IBOutlet private var lblValidateStreangth: UILabel!
    @IBOutlet private var txtFPhoneNumber: DesignableUITextField!
    @IBOutlet private var txtFPassword: DesignableUITextField!
    @IBOutlet private var btnEyePassword: UIButton!
    @IBOutlet private var btnForgotPass: UIButton!
    @IBOutlet private var lblLoginWith: UILabel!
    @IBOutlet private var btnLogin: UIButton!
    @IBOutlet private var lblSignUp: UILabel!
    var iconClick = true
    var placeholderText = Bool()
    override func viewDidLoad() {
        super.viewDidLoad()
        setPlaceholderProperties()
        addTapGesture()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        removeView()
    }
    func addTapGesture() {
        self.lblSignUp.isUserInteractionEnabled = true
        let tapgesture = UITapGestureRecognizer(target: self, action: #selector(tappedOnLabel(_ :)))
        tapgesture.numberOfTapsRequired = 1
        self.lblSignUp.addGestureRecognizer(tapgesture)
    }
    @objc func tappedOnLabel(_ gesture: UITapGestureRecognizer) {
        guard let text = self.lblSignUp.text else { return }
        let objSignUp = (text as NSString).range(of: "Sign up")
        if gesture.didTapAttributedTextInLabel(label: self.lblSignUp, inRange: objSignUp) {
            guard let objRegisterVC = StoryBoard.login().instantiateViewController(withIdentifier: "SignUpVC")
                    as? SignUpVC else { return }
            self.navigationController?.pushViewController(objRegisterVC, animated: true)
        }

        /* // for terms & condition - privacy policy
        let privacyPolicyRange = (text as NSString).range(of: "privacy policy")
        let termsAndConditionRange = (text as NSString).range(of: "terms and condition")
        if gesture.didTapAttributedTextInLabel(label: self.lblSignUp, inRange: privacyPolicyRange) {
            print("user tapped on privacy policy text")
        } else if gesture.didTapAttributedTextInLabel(label: self.lblSignUp, inRange: termsAndConditionRange){
            print("user tapped on terms and conditions text")
        }
        */
    }

    func setPlaceholderProperties() {
        txtFPhoneNumber.placeholder = "login_place_holder_txt_phone".localized()
        txtFPassword.placeholder = "login_place_holder_txt_pass".localized()
        txtFPhoneNumber.setPlaceHolderTextColor(.labelClr)
        txtFPassword.setPlaceHolderTextColor(.labelClr)
    }
    func removeView() {
        if let foundView = navigationController?.view.viewWithTag(102) {
            foundView.removeFromSuperview()
        }
    }
    func unValidate(lbl: UILabel, view: UIView) {
        view.layer.borderColor = UIColor.red.cgColor
        view.layer.borderWidth = 1.0
    }
    @IBAction private func btnTappedPassHide(_ sender: UIButton) {
        txtFPassword.isSecureTextEntry = !iconClick
        btnEyePassword.setImage(UIImage(named: iconClick ? "eyeIcon" : "closeEyeIcon"), for: .normal)
        iconClick.toggle()
    }
    @IBAction private func btnTappedForgotPass(_ sender: UIButton) {
        guard let objToForgotVC = StoryBoard.login().instantiateViewController(withIdentifier: "ForgotVC") as? ForgotVC  else { return }
        self.navigationController?.pushViewController(objToForgotVC, animated: true)
    }
    @IBAction private func btnTappedLogin(_ sender: UIButton) {
        if (txtFPhoneNumber.text?.isEmpty)! {
            txtFPhoneNumber.shakeTextField()
        } else if (txtFPassword.text?.isEmpty)! {
            txtFPassword.shakeTextField()
        } else if !(txtFPassword.text!.isValidPassword()) {
            txtFPassword.shakeTextField()
        } else {
            // Redirect to home screen
        }
    }
    
    @IBAction private func btnSocialLoginTap(_ sender: UIButton) {
        switch sender.tag {
        case 0:
            print("Login with Google")
        case 1:
            print("Login with FB")
        case 2:
            print("Login with Apple")
        default: break
        }
    }
}
