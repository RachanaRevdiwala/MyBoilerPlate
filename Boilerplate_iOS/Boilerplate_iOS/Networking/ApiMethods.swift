//
//  ApiMethods.swift
//  Boilerplate_iOS
//
//  Created by Rachana's M1 on 04/04/22.
//

import Alamofire

// MARK: - CHECK NETOWRK AVAILABLITITY
func isNetworkAvailable(completionHandler: @escaping (_ success: Bool, _ message: String) -> Void) {
    let reachability = NetworkReachabilityManager()
    reachability?.startListening { status in
        switch status {
        case .notReachable:
            completionHandler(false, "network_check_connection".localized())
            print("The network is not reachable")
        case .unknown:
            completionHandler(false, "network_unknown".localized())
            print("It is unknown whether the network is reachable")
        // not sure what to do for this case
        case .reachable(.cellular):
            completionHandler(true, "network_cellular".localized())
            print("The network is reachable over the WWAN connection")
        case .reachable(.ethernetOrWiFi):
            completionHandler(true, "network_ethernetOrWiFi".localized())
            print("The network is reachable over the WiFi connection")
        }
    }
}
