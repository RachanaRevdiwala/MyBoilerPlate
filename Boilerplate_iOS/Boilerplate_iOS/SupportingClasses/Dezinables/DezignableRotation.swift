//
//  DezignableRotation.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import Darwin
import UIKit

// Can not previewed in Interface Builder
public protocol DezignableRotation {
    var rotation: CGFloat { get set }
}

public extension DezignableRotation where Self: UIView {
    func setupRotation() {
        if rotation.isNaN || rotation < -360 || rotation > 360 {
            return
        }
        transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi) * rotation / 180)
    }
}
