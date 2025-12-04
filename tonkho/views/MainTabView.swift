//
//  MainTabView.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Trang chủ", systemImage: "house.fill")
                }
                .tag(0)
            
            LopListView()
                .tabItem {
                    Label("Lốp", systemImage: "circle.grid.2x2.fill")
                }
                .tag(1)
            
            HangLopView()
                .tabItem {
                    Label("Hãng lốp", systemImage: "building.2.fill")
                }
                .tag(2)
            
            SettingsView()
                .tabItem {
                    Label("Cài đặt", systemImage: "gearshape.fill")
                }
                .tag(3)
        }
    }
}

#Preview {
    MainTabView()
}


