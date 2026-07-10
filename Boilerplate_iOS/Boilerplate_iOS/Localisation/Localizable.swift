//
//  Localizable.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 08/04/22.
//

import Foundation
import UIKit
extension String {
    func localized() -> String {
        return NSLocalizedString(self, tableName: nil, bundle: Bundle.localizedBundle(), value: "", comment: "")
    }
    func localizeWithFormat(arguments: CVarArg...) -> String {
        return String(format: localized(), arguments: arguments)
    }
}
public extension Bundle {
    private static var bundle: Bundle!
    static func localizedBundle() -> Bundle! {
        if bundle == nil {
            let appLang = UserDefaults.standard.string(forKey: "app_lang") ?? "en"
            let path = Bundle.main.path(forResource: appLang, ofType: "lproj")
            bundle = Bundle(path: path!)
        }
        return bundle
    }
    static func setLanguage(lang: String) {
        UserDefaults.standard.set(lang, forKey: "app_lang")
        let path = Bundle.main.path(forResource: lang, ofType: "lproj")
        bundle = Bundle(path: path!)
    }
}

extension UITextView {
    @IBInspectable var localizedText: String {
        get { return "" }
        set {
            text = NSLocalizedString(newValue, comment: "")
        }
    }
}

extension UIBarItem {
    @IBInspectable var localizedTitle: String {
        get { return "" }
        set {
            title = NSLocalizedString(newValue, comment: "")
        }
    }
}

extension UILabel {
    @IBInspectable var localizedText: String {
        get { return "" }
        set {
            text = NSLocalizedString(newValue, comment: "")
        }
    }
}

extension UINavigationItem {
    @IBInspectable var localizedTitle: String {
        get { return "" }
        set {
            title = NSLocalizedString(newValue, comment: "")
        }
    }
}

extension UIButton {
    @IBInspectable var localizedTitle: String {
        get { return "" }
        set {
            setTitle(NSLocalizedString(newValue, comment: ""), for: UIControl.State())
        }
    }
}

extension UISearchBar {
    @IBInspectable var localizedPrompt: String {
        get { return "" }
        set {
            prompt = NSLocalizedString(newValue, comment: "")
        }
    }

    @IBInspectable var localizedPlaceholder: String {
        get { return "" }
        set {
            placeholder = NSLocalizedString(newValue, comment: "")
        }
    }
}

extension UISegmentedControl {
    @IBInspectable var localized: Bool {
        get { return true }
        set {
            for index in 0 ..< numberOfSegments {
                let title = NSLocalizedString(titleForSegment(at: index)!, comment: "")
                setTitle(title, forSegmentAt: index)
            }
        }
    }
}
