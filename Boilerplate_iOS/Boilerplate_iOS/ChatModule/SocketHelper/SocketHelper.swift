//
//  SocketHelper.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 13/04/22.
//

import Foundation
import SocketIO
import UIKit

let eRequestChatList = "requestChatList"
let eSendMessage = "sendMessage"
let online = "online"
let eChatCount = "requestChatCount"
let eGlobalRoom = "globalRoom"
let eLikeMessage = "likeMessage"
let eTyping = "typing"
let newParam: [String: Any] = [
    "userId": SharedManager.shared.userId,
    "userName": SharedManager.shared.fullname
]

final class SocketHelper: NSObject {
    static let shared = SocketHelper()
    let manager = SocketManager(socketURL: URL(string: Constants.socketURL)!, config: [.log(true), .compress, .version(.three), .reconnects(true), .connectParams(newParam)])
    var socket: SocketIOClient!

    override init() {
        super.init()
        socket = manager.defaultSocket
        socket.on(clientEvent: .connect) { _, _ in
            let sendData = CustomOnlineOfflineStatusData(senderId: SharedManager.shared.userId, status: true)
            self.socket.emit(eGlobalRoom, CustomGlobalData(userId: SharedManager.shared.userId))
            self.updateOnlineOfflineStatus(data: sendData)
            self.socket.on("loggedInUser") { result, _ in
                guard !result.isEmpty,
                      let user = result as? [[String: Any]],
                      let _ = UIApplication.jsonData(from: user)
                else {
                    return
                }
            }
        }

        socket.on(clientEvent: .error) { data, ack in
            print(">>> socket error: \(data) || \(ack)")
        }

        socket.on(clientEvent: .disconnect) { data, ack in
            print(">>> socket disconnect: \(data) || \(ack)")
        }

        socket.on(clientEvent: SocketClientEvent.reconnect) { data, ack in
            print(">>> socket reconnected: \(data) || \(ack)")
        }
    }

    func establishConnection() {
        print(">>> current socket status == \(socket.status)")
        if !(socket.status == .connected) {
            socket.connect()
        }
    }

    func closeConnection() {
        socket.disconnect()
    }

    // CHAT LIST
    func requestChatList() {
        socket.emit(eRequestChatList, CustomGlobalData(userId: UserDefaults.standard.value(forKey: "currentUserId") as! String))
    }

    func listenNewChatList(completion: @escaping (_ userList: [ReceivedChatListData]?) -> Void) {
        socket.on("chatList") { result, _ in
            guard !result.isEmpty,
                  let user = result.first as? [[String: Any]],
                  let data = UIApplication.jsonData(from: user)
            else { return }
            do {
                let userModel = try JSONDecoder().decode([ReceivedChatListData].self, from: data)
                completion(userModel)
            } catch {
                print("Something happen wrong here...\(error)")
                completion(nil)
            }
        }
    }

    // UPDATE ONLINE/OFFLIINE
    func updateOnlineOfflineStatus(data: CustomOnlineOfflineStatusData?) {
        socket.emit(online, CustomOnlineOfflineStatusData(senderId: data?.senderId ?? "", status: data?.status ?? false))
    }

    func listenOnlineOffline(completion: @escaping (_ onlineData: OnlineData?) -> Void) {
        socket.on("userOnline") { result, _ in
            guard !result.isEmpty,
                  let user = result as? [[String: Any]],
                  let data = UIApplication.jsonData(from: user)
            else { return }
            do {
                let onlineData = try JSONDecoder().decode([OnlineData].self, from: data)
                completion(onlineData[0])
            } catch {
                print("Something happen wrong here...\(error)")
                completion(nil)
            }
        }
    }

    // MESSAGES SOCKET
    func sendMessage(data: SendMessageData?) {
        if let chatId = data?.chatId, let senderId = data?.senderId, let receiverId = data?.receiverId, let massage = data?.message {
            if let socket = socket {
                socket.emit(eSendMessage, CustomSendMessageData(chatId: chatId, senderId: senderId, receiverId: receiverId, message: massage, isMedia: false, file: ""))
            }
        }
    }

    func sendLikeUpdate(data: LikeMessageData?) {
        socket.emit(eLikeMessage, SendLikeData(messageId: data?.messageId ?? "", receiverId: data?.receiverId ?? "", status: data?.status ?? false))
    }

    func listenNewMessage(completion: @escaping (_ userList: MessageData?) -> Void) {
        socket.on("newMessage") { result, _ in
            guard !result.isEmpty,
                  let user = result as? [[String: Any]],
                  let data = UIApplication.jsonData(from: user)
            else {
                return
            }
            do {
                let chatModel = try JSONDecoder().decode([MessageData].self, from: data)
                chatModel.count >= 1 ? completion(chatModel[0]) : completion(nil)
            } catch {
                print("Something happen wrong here...\(error)")
                completion(nil)
            }
        }
    }
}
