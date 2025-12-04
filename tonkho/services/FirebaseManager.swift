//
//  FirebaseManager.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import Foundation
import FirebaseCore
import FirebaseFirestore
import FirebaseAuth
import FirebaseStorage

class FirebaseManager {
    static let shared = FirebaseManager()
    
    let db: Firestore
    let auth: Auth
    let storage: Storage
    
    private init() {
        // Firebase đã được configure trong AppDelegate/App
        self.db = Firestore.firestore()
        self.auth = Auth.auth()
        self.storage = Storage.storage()
    }
    
    // MARK: - Firestore Collections
    enum Collection {
        static let lop = "lop"
        static let hangLop = "HangLop"
    }
}


