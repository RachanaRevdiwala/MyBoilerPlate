//
//  DezignableCorner.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import UIKit

public protocol DezignableCorner {
    var cornerRadius: CGFloat { get set }
    var cornerCircle: Bool { get set }
}

public extension DezignableCorner where Self: UIView {
    func setupCorner() {
        let cornerRadius: CGFloat
        if cornerCircle {
            cornerRadius = frame.size.height / 2
        } else {
            cornerRadius = self.cornerRadius
        }

        if cornerRadius.isNaN || cornerRadius <= 0 {
            return
        }

        layer.cornerRadius = cornerRadius
    }
}
