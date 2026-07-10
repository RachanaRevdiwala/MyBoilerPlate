//
//  MessageCell.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 12/04/22.
//

import UIKit

class MessageCell: UITableViewCell {
    @IBOutlet var recieverImage: UIImageView!
    @IBOutlet var recieverChat: UILabel!
    @IBOutlet var likeButton: UIButton!
    @IBOutlet var likeAftrerButton: UIButton!
    @IBOutlet var userMessage: UILabel!
    @IBOutlet var userView: UIView!
    @IBOutlet var recieverView: UIView!
    @IBOutlet var senderBgView: UIView!
    @IBOutlet var reciverBgView: UIView!
    @IBOutlet var reciverImgHeight: NSLayoutConstraint!
    override func awakeFromNib() {
        super.awakeFromNib()
        recieverView.setCornerRadius(cornerRadius: 15, cornerMask: [.layerMaxXMaxYCorner, .layerMinXMaxYCorner, .layerMaxXMinYCorner])
        userView.setCornerRadius(cornerRadius: 15, cornerMask: [.layerMinXMinYCorner, .layerMinXMaxYCorner, .layerMaxXMinYCorner])
        likeAftrerButton.isHidden = true
        likeButton.isHidden = false
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}
