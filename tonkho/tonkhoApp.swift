//
//  tonkhoApp.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import SwiftUI
import FirebaseCore

@main
struct tonkhoApp: App {
    
    init() {
        // Cấu hình Firebase
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}
