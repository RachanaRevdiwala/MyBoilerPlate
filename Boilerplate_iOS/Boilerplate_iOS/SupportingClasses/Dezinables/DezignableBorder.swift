//
//  DezignableBorder.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import UIKit

public protocol DezignableBorder {
    var borderWidth: CGFloat { get set }
    var borderColor: UIColor? { get set }
    var borderTop: Bool { get set }
    var borderBottom: Bool { get set }
    var borderLeft: Bool { get set }
    var borderRight: Bool { get set }
    var borderScaleCorrection: Bool { get set }
}

public extension DezignableBorder where Self: UIView {
    func setupBorder() {
        if borderWidth.isNaN || borderWidth <= 0 || borderColor == nil {
            return
        }

        removeExistingBorderLayer()
        createBorderLayer()
        setupView()
    }

    fileprivate func removeExistingBorderLayer() {
        layer.sublayers?.forEach { layer in
            if layer.name == "dezignableBorderLayer" {
                layer.removeFromSuperlayer()
            }
        }
    }

    fileprivate func createBorderLayer() {
        let borderLayer = CALayer()
        borderLayer.name = "dezignableBorderLayer"
        borderLayer.borderWidth = scaledValue(borderWidth)
        borderLayer.borderColor = borderColor!.cgColor

        var frame = bounds

        if !borderLeft {
            frame.origin.x -= 1000
            frame.size.width += 1000
        }

        if !borderTop {
            frame.origin.y -= 1000
            frame.size.height += 1000
        }

        if !borderBottom {
            frame.size.height += 1000
        }

        if !borderRight {
            frame.size.width += 1000
        }

        borderLayer.frame = frame
        borderLayer.cornerRadius = layer.cornerRadius
        layer.addSublayer(borderLayer)
    }

    fileprivate func setupView() {
        clipsToBounds = true
    }

    fileprivate func scaledValue(_ value: CGFloat) -> CGFloat {
        return borderScaleCorrection ? value / UIScreen.main.scale : value
    }
}
