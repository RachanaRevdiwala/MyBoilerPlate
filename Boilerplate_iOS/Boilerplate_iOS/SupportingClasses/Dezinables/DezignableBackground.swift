//
//  DezignableBackground.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import UIKit

public protocol DezignableBackground {
    var backgroundFillColor: UIColor? { get set }
    var backgroundGradientStartColor: UIColor? { get set }
    var backgroundGradientStopColor: UIColor? { get set }
    var backgroundGradientStartPoint: CGPoint { get set }
    var backgroundGradientStopPoint: CGPoint { get set }
}

public extension DezignableBackground where Self: UIView {
    func setupBackground() {
        removeExistingBackgroundView()

        if backgroundFillColor != nil {
            createBackgroundFillLayer()
        } else if backgroundGradientStartColor != nil, backgroundGradientStopColor != nil {
            createBackgroundGradientLayer()
        }
    }

    fileprivate func removeExistingBackgroundView() {
        subviews.forEach { subview in
            if subview is BackgroundView {
                subview.removeFromSuperview()
            }
        }
    }

    fileprivate func createBackgroundFillLayer() {
        let view = BackgroundView(frame: bounds)
        let backgroundLayer = CALayer()
        backgroundLayer.name = "dezignableBackgroundLayer"
        backgroundLayer.frame = bounds
        backgroundLayer.cornerRadius = layer.cornerRadius
        backgroundLayer.backgroundColor = backgroundFillColor!.cgColor
        view.layer.addSublayer(backgroundLayer)
        insertSubview(view, at: 0)
    }

    fileprivate func createBackgroundGradientLayer() {
        let view = BackgroundView(frame: bounds)
        let backgroundLayer = CAGradientLayer()
        backgroundLayer.name = "dezignableBackgroundLayer"
        backgroundLayer.frame = bounds
        backgroundLayer.cornerRadius = layer.cornerRadius
        backgroundLayer.colors = [backgroundGradientStartColor!.cgColor, backgroundGradientStopColor!.cgColor]
        backgroundLayer.startPoint = backgroundGradientStartPoint
        backgroundLayer.endPoint = backgroundGradientStopPoint
        view.layer.addSublayer(backgroundLayer)
        insertSubview(view, at: 0)
    }
}

private class BackgroundView: UIView {
    public static func showAlert(sender: UIViewController, title: String, message: String) {
        let alertView = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alertView.addAction(UIAlertAction(title: "Ok", style: .cancel, handler: nil))
        sender.present(alertView, animated: true, completion: nil)
    }
}
