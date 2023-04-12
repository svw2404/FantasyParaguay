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
    

        private let PREFS_NAME = "donacion-sangre.sharedpreferences"
        
        private let pref: UserDefaults = UserDefaults.standard
        

        private func set(_ key: String, value: Int) {
            pref.set(value, forKey: key)
            pref.synchronize()
        }

        private func set(_ key: String, value: String) {
            pref.set(value, forKey: key)
            pref.synchronize()
        }

        private func set(_ key: String, value: Bool) {
            pref.set(value, forKey: key)
            pref.synchronize()
        }


        private func getInt(_ key: String) -> Int {
            return pref.object(forKey: key) as? Int ?? 0
        }

        private func getString(_ key: String) -> String {
            return pref.string(forKey: key) ?? ""
        }

        private func getBoolean(_ key: String) -> Bool {
            return pref.bool(forKey: key)
        }

        func setToken(_ msg: String?) {
            if let token = msg {
                set("TOKEN", value: token)
            }
        }

        func getToken() -> String? {
            if let token = pref.string(forKey: "TOKEN") {
                return token
            }
            return nil
        }

        func setID(_ msg: String?) {
            if let id = msg {
                set("ID", value: id)
            }
        }

        func getID() -> String {
            return getString("ID")
        }

        func clearData() {
            pref.removePersistentDomain(forName: PREFS_NAME)
            pref.synchronize()
        }
}
    
    
    
    
    
    
    
    
    
    
    
    

