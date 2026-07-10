//
//  ChatExtensions.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 12/04/22.
//

import Foundation
import UIKit
extension UIColor {
    static var yellow: UIColor {
        return UIColor(named: "yellow") ?? .clear
    }
    static var gray: UIColor {
        return UIColor(named: "gray") ?? .clear
    }
    static var appBgColor: UIColor {
        return UIColor(named: "appBgColor") ?? .clear
    }
    static var green: UIColor {
        return UIColor(named: "green") ?? .clear
    }
    static var appPlaceholder: UIColor {
        return UIColor(named: "placeholder")!
    }
    static var appBorder: UIColor {
        return UIColor(named: "appBorder")!
    }
    static var textfieldBG: UIColor {
        return UIColor(named: "textfield_bg")!
    }
    static var notificationred: UIColor {
        return UIColor(named: "notification_red")!
    }
    static var chatpin: UIColor {
        return UIColor(named: "chat_pin")!
    }
    static var applight: UIColor {
        return UIColor(named: "light")!
    }
}
extension UIView {
    func setCornerRadius(cornerRadius: CGFloat = 20, cornerMask: CACornerMask) {
        layer.maskedCorners = cornerMask
        layer.cornerRadius = cornerRadius
    }
}
