//
//  HangLop.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import Foundation

// Model Hãng lốp
struct HangLop: Identifiable, Codable {
    var id: String
    var ten: String
    
    init(id: String = UUID().uuidString, ten: String = "") {
        self.id = id
        self.ten = ten
    }
}

