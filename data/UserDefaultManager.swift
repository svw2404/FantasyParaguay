//
//  UserDefaultManager.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-12.
//

import Foundation

class UserDefaultManager{
    
    //funciones del token
    /*static func saveToken(token: String?){
        let defaults = UserDefaults.standard
        defaults.set(token, forKey: "token")
    }
    
    static func getToken() -> String?{
        let defaults = UserDefaults.standard
        let token = defaults.string(forKey: "token")
        return token
    }
    
    static func deleteToken(){
        let defaults = UserDefaults.standard
        defaults.removeObject(forKey: "token")
    }*/
    

        static let PREFS_NAME = "donacion-sangre.sharedpreferences"
        
        static let pref: UserDefaults = UserDefaults.standard
        

        static func set(_ key: String, value: Int) {
            pref.set(value, forKey: key)
            pref.synchronize()
        }

        static func set(_ key: String, value: String) {
            pref.set(value, forKey: key)
            pref.synchronize()
        }

        static func set(_ key: String, value: Bool) {
            pref.set(value, forKey: key)
            pref.synchronize()
        }


        static func getInt(_ key: String) -> Int {
            return pref.object(forKey: key) as? Int ?? 0
        }

        static func getString(_ key: String) -> String {
            return pref.string(forKey: key) ?? ""
        }

        static func getBoolean(_ key: String) -> Bool {
            return pref.bool(forKey: key)
        }

        static func setToken(_ msg: String?) {
            if let token = msg {
                set("TOKEN", value: token)
            }
        }

        static func getToken() -> String? {
            if let token = pref.string(forKey: "TOKEN") {
                return token
            }
            return nil
        }

        static func setPlayerID(_ msg: String?) {
            if let id = msg {
                set("ID", value: id)
            }
        }

        static func getPlayerID() -> String {
            return getString("ID")
        }

        static func clearData() {
            pref.removePersistentDomain(forName: PREFS_NAME)
            pref.synchronize()
        }
}
    
    
    
    
    
    
    
    
    
    
    
    

