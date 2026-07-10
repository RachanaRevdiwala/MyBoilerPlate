//
//  DesignableUITextView.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import UIKit
class DesignableUITextView: UITextView, UITextViewDelegate {
    private var kAssociationKeyMaxLength: Int = 0
    
    var padding: UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: paddingValue, bottom: 0, right: paddingValue)
    }
    
    func textRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    func editingRect(forBounds bounds: CGRect) -> CGRect {
        return bounds.inset(by: padding)
    }
    
    @IBInspectable var paddingValue: CGFloat = 0
    
    @IBInspectable var borderColor: UIColor? = UIColor.clear {
        didSet {
            layer.borderColor = borderColor?.cgColor
        }
    }
    
    @IBInspectable var borderWidth: CGFloat = 0 {
        didSet {
            layer.borderWidth = borderWidth
        }
    }
    
    @IBInspectable var cornerRadius: CGFloat = 0 {
        didSet {
            layer.cornerRadius = self.cornerRadius
            layer.masksToBounds = self.cornerRadius > 0
        }
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    override func draw(_: CGRect) {
        layer.cornerRadius = cornerRadius
        layer.borderWidth = borderWidth
        layer.borderColor = borderColor?.cgColor
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        setup()
    }
    func setup() {
        textContainer.lineBreakMode = .byWordWrapping
    }
    @IBInspectable var localizeString: String = "" {
        didSet {
#if TARGET_INTERFACE_BUILDER
            let bundle = Bundle(for: type(of: self))
            self.text = bundle.localizedString(forKey: self.localizeString, value: "", table: nil)
#else
            self.text = NSLocalizedString(self.localizeString, comment: "")
#endif
        }
    }
    // MARK: MaxLength Start
    private var maxLengths = [UITextView: Int]()
    @IBInspectable var maxLength: Int {
        get {
            
            guard let length = maxLengths[self]
            else {
                return Int.max
            }
            return length
        }
        set {
            maxLengths[self] = newValue
            self.delegate = self
        }
    }
    @objc
    func limitLength(textView: UITextView) {
        guard let prospectiveText = textView.text,
              prospectiveText.count > maxLength
        else {
            return
        }
        let selection = selectedTextRange
        let maxCharIndex = prospectiveText.index(prospectiveText.startIndex, offsetBy: maxLength)
        text = String(prospectiveText[..<maxCharIndex])
        selectedTextRange = selection
    }
    public func textViewDidChange(_ textView: UITextView) {
        limitLength(textView: textView)
    }
    public func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        scrollToBottom()
        return true
    }
    public func textViewShouldEndEditing(_ textView: UITextView) -> Bool {
        scrollToBottom()
        return true
    }
    func scrollToBottom() {
        let location = text.count - 1
        let bottom = NSRange(location: location, length: 1)
        self.scrollRangeToVisible(bottom)
    }
    // MARK: MaxLength End
}
