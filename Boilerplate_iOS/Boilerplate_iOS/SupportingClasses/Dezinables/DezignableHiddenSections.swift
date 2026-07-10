//
//  DezignableHiddenSections.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import Foundation

public protocol DezignableHiddenSections {
    func hideSection(_ section: Int)
    func showSection(_ section: Int)
    func isSectionHidden(_ section: Int) -> Bool
}
