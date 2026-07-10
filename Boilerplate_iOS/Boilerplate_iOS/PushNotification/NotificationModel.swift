//
//  NotificationModel.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import Foundation
struct NotificationModel: Codable {
    let toUser: String?
    let fromUser: String
    let action: String
    let title: String
    let type: String
    let content: String
}
