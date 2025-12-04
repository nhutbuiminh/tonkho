//
//  HomeView.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Image(systemName: "circle.grid.2x2.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)
                
                Text("Quản lý tồn kho lốp")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("Chào mừng đến với ứng dụng quản lý tồn kho")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .navigationTitle("Trang chủ")
        }
    }
}

#Preview {
    HomeView()
}


