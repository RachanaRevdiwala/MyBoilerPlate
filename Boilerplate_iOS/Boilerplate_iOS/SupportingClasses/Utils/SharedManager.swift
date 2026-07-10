//
//  SharedManager.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import Foundation

class SharedManager {
    
    static var shared : SharedManager = SharedManager()
    var userName : String = ""
    var userPhone : Int = 0
    var userId : String = ""
    var fullname : String = ""
    private init() {}
    
}
