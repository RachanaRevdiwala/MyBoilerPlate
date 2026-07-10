//
//  ChatCell.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 12/04/22.
//

import UIKit
class ChatCell: UITableViewCell {
    @IBOutlet var lblBadge: UILabel!
    @IBOutlet var lblTime: UILabel!
    @IBOutlet var lblUser: UILabel!
    @IBOutlet var imgProfile: UIImageView!
    @IBOutlet var imgOnline: UIImageView!
    @IBOutlet var lblStatus: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
}
