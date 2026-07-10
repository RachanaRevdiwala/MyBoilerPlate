//
//  MessageVC.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 12/04/22.
//

import UIKit

class MessageVC: UIViewController {
    @IBOutlet private var aTopView: UIView!
    @IBOutlet private var lblJobLocation: UILabel!
    @IBOutlet private var lblJobTitle: UILabel!
    @IBOutlet private var lblStartDate: UILabel!
    @IBOutlet private var tblChat: UITableView!
    @IBOutlet private var lblUserName: UILabel!
    @IBOutlet private var imgProfile: UIImageView!
    var currentUser : String?
    var imgUser: UIImage?
    override func viewDidLoad() {
        super.viewDidLoad()
        tblChat.tableHeaderView = aTopView
        tblChat.estimatedSectionHeaderHeight = 116
        if #available(iOS 15.0, *) {
            tblChat.sectionHeaderTopPadding = .leastNormalMagnitude
        } else {
            // Fallback on earlier versions
        }
        imgProfile.image = imgUser
        lblUserName.text = currentUser
        tblChat.register(UINib(nibName: "MessageCell", bundle: nil), forCellReuseIdentifier: "MessageCell")
    }
    @IBAction private func btnMessageBackTap(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction private func btnMoreTap(_ sender: UIButton) {
        self.present(yourActionSheet(), animated: true) {
            print("completion block")
        }
    }
    func yourActionSheet() -> UIAlertController {
        let alert = UIAlertController(title: currentUser, message: "Please Select an Option", preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Delete this User", style: .destructive) { _ in
            // onAction1()
        }
        )
        alert.addAction(UIAlertAction(title: "Report Chat", style: .default) { _ in
            // onAction2()
        }
        )
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel) { _ in
            // onCancel()
        }
        )
        return alert
    }
}

extension MessageVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 5
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let msgCell = tableView.dequeueReusableCell(withIdentifier: "MessageCell", for: indexPath) as? MessageCell else { return UITableViewCell() }
        msgCell.likeButton.isSelected = false
        msgCell.likeButton.isHidden = false
        msgCell.likeAftrerButton.isHidden = true
        msgCell.likeButton.tag = indexPath.row
        msgCell.recieverImage.image = imgUser
        if indexPath.row != 0 {
            msgCell.reciverImgHeight.constant = 30
            msgCell.reciverImgHeight.constant = 0
        }
        msgCell.selectionStyle = .none
        return msgCell
    }
    func tableView(_ tableView: UITableView, heightForRowAt _: IndexPath) -> CGFloat {
        if tableView == tblChat {
            return UITableView.automaticDimension
        }
        return 40
    }
}
