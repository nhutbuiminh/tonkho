//
//  Lop.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import Foundation

// Enum cho đơn vị tính
enum DonViTinh: String, Codable, CaseIterable {
    case cai = "cái"
    case bo = "bộ"
    case lit = "lít"
}

// Model Lốp
struct Lop: Identifiable, Codable {
    var id: String
    var tenLop: String
    var D: Int
    var C: Int
    var R: Int
    var hangLop: String  // ID của hãng lốp
    var soLuongTon: Int
    var ngayNhap: String  // Ngày nhập (String format: dd/MM/yyyy)
    var tuanSanXuat: String  // Tuần sản xuất
    var giaNhap: Int
    var giaBan: Int
    var dvt: String
    
    init(
        id: String = UUID().uuidString,
        tenLop: String = "",
        D: Int = 0,
        C: Int = 0,
        R: Int = 0,
        hangLop: String = "",
        soLuongTon: Int = 0,
        ngayNhap: String = "",
        tuanSanXuat: String = "",
        giaNhap: Int = 0,
        giaBan: Int = 0,
        dvt: String = "cái"
    ) {
        self.id = id
        self.tenLop = tenLop
        self.D = D
        self.C = C
        self.R = R
        self.hangLop = hangLop
        self.soLuongTon = soLuongTon
        self.ngayNhap = ngayNhap
        self.tuanSanXuat = tuanSanXuat
        self.giaNhap = giaNhap
        self.giaBan = giaBan
        self.dvt = dvt
    }
}

