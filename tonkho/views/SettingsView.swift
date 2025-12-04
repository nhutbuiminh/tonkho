//
//  SettingsView.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationView {
            List {
                Section("Thông tin") {
                    HStack {
                        Text("Phiên bản")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                }
                
                Section("Hỗ trợ") {
                    Button(action: {
                        // TODO: Thêm chức năng hỗ trợ
                    }) {
                        HStack {
                            Text("Liên hệ hỗ trợ")
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                }
            }
            .navigationTitle("Cài đặt")
        }
    }
}

#Preview {
    SettingsView()
}


