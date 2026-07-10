//
//  SocketModels.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 13/04/22.
//

import Foundation
import SocketIO
import UIKit
struct CustomGlobalData: SocketData {
    let userId: String
    func socketRepresentation() -> SocketData {
        return ["userId": userId]
    }
}
struct CustomSendMessageData: SocketData {
    let chatId: String
    let senderId: String
    let receiverId: String
    let message: String
    let isMedia: Bool
    let file: String
    func socketRepresentation() -> SocketData {
        return ["chatId": chatId, "senderId": senderId, "receiverId": receiverId, "message": message, "isMedia": isMedia, "file": file]
    }
}
struct CustomOnlineOfflineStatusData: SocketData {
    let senderId: String
    let status: Bool
    func socketRepresentation() -> SocketData {
        return ["senderId": senderId, "status": status]
    }
}
struct SendLikeData: SocketData {
    let messageId: String
    let receiverId: String
    let status: Bool
    func socketRepresentation() -> SocketData {
        return ["messageId": messageId, "receiverId": receiverId, "status": status]
    }
}
struct SendMessageData: Codable {
    var chatId: String?
    var senderId: String?
    var receiverId: String?
    var message: String?
    var file: String?
    var isMedia: Bool?
}
class MessageData: Codable {
    var isLiked, isMedia: Bool?
    let id, chatID, senderID, createdAt, file: String?
    let message: String?
    enum CodingKeys: String, CodingKey {
        case isLiked, isMedia
        case id = "_id"
        case chatID = "chatId"
        case senderID = "senderId"
        case createdAt, message, file
    }
    init(isLiked: Bool?, id: String?, chatID: String?, senderID: String?, createdAt: String?, message: String?, isMedia: Bool?, file: String?) {
        self.isLiked = isLiked
        self.id = id
        self.chatID = chatID
        self.senderID = senderID
        self.createdAt = createdAt
        self.message = message
        self.isMedia = isMedia
        self.file = file
    }
}
struct LikeMessageData: Codable {
    var messageId: String
    var receiverId: String
    var status: Bool
}
class OnlineData: Codable {
    let isOnline: Bool?
    let chatId: String?
}
struct ReceivedChatListData: Codable {
    var cId: String?
    var chatId: String?
    var message: String?
    var firstName: String?
    var image: String?
    var isTyping: Bool?
    var lastChatOn: String?
    var lastName: String?
    var latestMessage: String?
    var onlineStatus: Bool?
    var unReadCount: Int?
    var userId: String?
    var showOnlineStatus: Bool?
    enum CodingKeys: String, CodingKey {
        case cId = "_id"
        case chatId
        case message
        case firstName
        case image
        case isTyping
        case lastChatOn
        case lastName
        case latestMessage
        case onlineStatus
        case unReadCount
        case userId
        case showOnlineStatus
    }
    init(cId: String?, chatId: String?, message: String?, firstName: String?, image: String?, isTyping: Bool?, lastChatOn: String?, lastName: String?, latestMessage: String?, onlineStatus: Bool?, unReadCount: Int?, userId: String?, showOnlineStatus: Bool?) {
        self.cId = cId
        self.chatId = chatId ?? ""
        self.message = message
        self.firstName = firstName
        self.image = image
        self.isTyping = isTyping
        self.lastChatOn = lastChatOn
        self.lastName = lastName
        self.latestMessage = latestMessage
        self.onlineStatus = onlineStatus
        self.unReadCount = unReadCount
        self.userId = userId
        self.showOnlineStatus = showOnlineStatus
    }
}

extension UIApplication {
    static func jsonString(from object: Any) -> String? {
        guard let data = jsonData(from: object) else {
            return nil
        }
        return String(data: data, encoding: String.Encoding.utf8)
    }
    static func jsonData(from object: Any) -> Data? {
        guard let data = try? JSONSerialization.data(withJSONObject: object, options: []) else {
            return nil
        }
        return data
    }
}
