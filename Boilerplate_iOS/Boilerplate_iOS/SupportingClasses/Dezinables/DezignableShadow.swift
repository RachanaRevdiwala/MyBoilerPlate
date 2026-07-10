//
//  DezignableShadow.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import UIKit

public protocol DezignableShadow {
    var boxShadowColor: UIColor? { get set }
    var boxShadowRadius: CGFloat { get set }
    var boxShadowOpacity: CGFloat { get set }
    var boxShadowOffset: CGPoint { get set }
}

public extension DezignableShadow where Self: UIView {
    func setupShadow() {
        guard let shadowColor = boxShadowColor else {
            return
        }

        layer.shadowColor = shadowColor.cgColor

        if !boxShadowRadius.isNaN, boxShadowRadius > 0 {
            layer.shadowRadius = boxShadowRadius
        }

        if !boxShadowOpacity.isNaN, boxShadowOpacity >= 0, boxShadowOpacity <= 1 {
            layer.shadowOpacity = Float(boxShadowOpacity)
        } else {
            layer.shadowOpacity = 1.0
        }

        if !boxShadowOffset.x.isNaN {
            layer.shadowOffset.width = boxShadowOffset.x
        }

        if !boxShadowOffset.y.isNaN {
            layer.shadowOffset.height = boxShadowOffset.y
        }

        layer.masksToBounds = false
    }
}
