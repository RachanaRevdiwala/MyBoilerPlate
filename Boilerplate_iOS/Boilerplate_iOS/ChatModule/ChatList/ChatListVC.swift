//
//  ChatListVC.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 12/04/22.
//

import UIKit
class ChatListVC: UIViewController {
    @IBOutlet private var searchBar: UISearchBar!
    @IBOutlet private var tableView: UITableView!
    @IBOutlet private var imgProfile: UIImageView!
    var filteredData: [String]!
    var isSearch = false
    var arrChatList: [String] = ["Hitesh", "Chetan", "Rajasekhar", "Arjun", "Prashanth", "Ragini", "Sagar", "Bincy"]
    override func viewDidLoad() {
        super.viewDidLoad()
        searchBar.delegate = self
        searchBar.placeholder = "Search"
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    @IBAction private func btnProfileChatTap(_: Any) {
        
    }
    @IBAction private func btnNotificationChatTap(_: Any) {
        
    }
}

extension ChatListVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        if isSearch {
            return filteredData.count
        } else {
            return arrChatList.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CellChat", for: indexPath) as? ChatCell
        if isSearch {
            cell!.lblUser.text = filteredData[indexPath.row]
            cell!.lblBadge.text = "\(indexPath.row)"
            cell!.imgProfile.image = UIImage(named: "profile_1")
            return cell!
        } else {
            cell!.lblUser.text = arrChatList[indexPath.row]
            cell!.lblBadge.text = "\(indexPath.row)"
            cell!.imgProfile.image = UIImage(named: "profile_1")
            return cell!
        }
    }
    func tableView(_: UITableView, heightForRowAt _: IndexPath) -> CGFloat {
        return 68
    }
    private func tableView(tableView _: UITableView, canEditRowAtIndexPath _: NSIndexPath) -> Bool {
        return true
    }
    func tableView(_: UITableView, trailingSwipeActionsConfigurationForRowAt _: IndexPath) -> UISwipeActionsConfiguration? {
        let chatpin = UIContextualAction(style: .normal, title: "", handler: { (_: UIContextualAction, _: UIView, success: (Bool) -> Void) in
            print("chat pin tapped")
            success(true)
        })
        chatpin.image = UIImage(named: "chat_pin")
        chatpin.backgroundColor = UIColor.chatpin
        let leftdelete = UIContextualAction(style: .normal, title: "", handler: { (_: UIContextualAction, _: UIView, success: (Bool) -> Void) in
            print("delete tapped")
            success(true)
        })
        leftdelete.image = UIImage(named: "icon_delete")
        leftdelete.backgroundColor = UIColor.notificationred
        return UISwipeActionsConfiguration(actions: [leftdelete, chatpin])
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let currentUser : String?
        if isSearch {
            currentUser = filteredData[indexPath.row]
        } else {
            currentUser = arrChatList[indexPath.row]
        }
        guard let objChat = self.storyboard?.instantiateViewController(withIdentifier: "MessageVC")
                as? MessageVC else { return }
        objChat.currentUser = currentUser
        objChat.imgUser = UIImage(named: "profile_1")
        navigationController?.pushViewController(objChat, animated: true)
    }
}

extension ChatListVC: UISearchBarDelegate {
    func searchBarTextDidBeginEditing(_: UISearchBar) {
        isSearch = false
        tableView.reloadData()
    }
    func searchBar(_: UISearchBar, textDidChange searchText: String) {
        filteredData = searchText.isEmpty ? arrChatList : arrChatList.filter { (item: String) -> Bool in
            item.range(of: searchText, options: .caseInsensitive, range: nil, locale: nil) != nil
        }
        if filteredData.isEmpty {
            tableView.isHidden = true
        } else {
            isSearch = true
            tableView.isHidden = false
            tableView.reloadData()
        }
    }
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        print("search button click")
    }
}
