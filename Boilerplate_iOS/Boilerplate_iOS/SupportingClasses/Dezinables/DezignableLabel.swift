//
//  DezignableLabel.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import UIKit

@IBDesignable open class DezignableLabel: UILabel, DezignableBorder, DezignableCorner, DezignableRotation, DezignableBackground, DezignableShadow {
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
  
    @IBInspectable open var cornerRadius: CGFloat = 0 {
        didSet {
            layer.cornerRadius = self.cornerRadius
            layer.masksToBounds = self.cornerRadius > 0
          //  setupCorner()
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
            self.setupShadow()
        }
    }

    override open func layoutSubviews() {
        super.layoutSubviews()
        setupBackground()
        setupBorder()
        setupCorner()
    }
}
