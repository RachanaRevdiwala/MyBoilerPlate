//
//  DezignableButton.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import UIKit

@IBDesignable open class DezignableButton: UIButton, DezignableBorder, DezignableCorner, DezignableRotation,
                                           DezignableBackground, DezignableShadow, DezignableHighlight {
    @IBInspectable open var backgroundFillColor: UIColor? {
        didSet {
            setupBackground()
        }
    }

    @IBInspectable open var backgroundGradientStartColor: UIColor? {
        didSet {
            setupBackground()
        }
    }

    @IBInspectable open var backgroundGradientStopColor: UIColor? {
        didSet {
            setupBackground()
        }
    }

    @IBInspectable open var backgroundGradientStartPoint: CGPoint = .zero {
        didSet {
            setupBackground()
        }
    }

    @IBInspectable open var backgroundGradientStopPoint: CGPoint = .zero {
        didSet {
            setupBackground()
        }
    }

    @IBInspectable open var borderWidth: CGFloat = .nan {
        didSet {
            setupBorder()
        }
    }

    @IBInspectable open var borderColor: UIColor? {
        didSet {
            setupBorder()
        }
    }

    @IBInspectable open var borderTop: Bool = false {
        didSet {
            setupBorder()
        }
    }

    @IBInspectable open var borderBottom: Bool = false {
        didSet {
            setupBorder()
        }
    }

    @IBInspectable open var borderLeft: Bool = false {
        didSet {
            setupBorder()
        }
    }

    @IBInspectable open var borderRight: Bool = false {
        didSet {
            setupBorder()
        }
    }

    @IBInspectable open var borderScaleCorrection: Bool = false {
        didSet {
            setupBorder()
        }
    }

    @IBInspectable open var cornerRadius: CGFloat = .nan {
        didSet {
            setupCorner()
        }
    }

    @IBInspectable open var cornerCircle: Bool = false {
        didSet {
            setupCorner()
        }
    }

    @IBInspectable open var rotation: CGFloat = .nan {
        didSet {
            setupRotation()
        }
    }

    @IBInspectable open var boxShadowColor: UIColor? {
        didSet {
            setupShadow()
        }
    }

    @IBInspectable open var boxShadowRadius: CGFloat = .nan {
        didSet {
            setupShadow()
        }
    }

    @IBInspectable open var boxShadowOpacity: CGFloat = .nan {
        didSet {
            setupShadow()
        }
    }

    @IBInspectable open var boxShadowOffset: CGPoint = .zero {
        didSet {
            setupShadow()
        }
    }

    @IBInspectable open var selectedBackgroundColor: UIColor? {
        didSet {
            backgroundColor = isSelected ? selectedBackgroundColor : super.backgroundColor
        }
    }

    @IBInspectable open var highlightBackgroundColor: UIColor? {
        didSet {
            backgroundColor = isHighlighted ? highlightBackgroundColor : super.backgroundColor
        }
    }

    @IBInspectable open var normalBackgroundColor: UIColor?

    override open var isSelected: Bool {
        get {
            return super.isSelected
        }
        set {
            if let selectedBackgroundColor = self.selectedBackgroundColor {
                self.backgroundColor = newValue ? selectedBackgroundColor : self.normalBackgroundColor
            }
            super.isSelected = newValue
        }
    }

    override open var isHighlighted: Bool {
        get {
            return super.isHighlighted
        }
        set {
            if let highlightBackgroundColor = self.highlightBackgroundColor {
                self.backgroundColor = newValue ? highlightBackgroundColor : normalBackgroundColor
            }
            super.isHighlighted = newValue
        }
    }

    override open func layoutSubviews() {
        super.layoutSubviews()
        setupBackground()
        setupBorder()
        setupCorner()
    }
}
