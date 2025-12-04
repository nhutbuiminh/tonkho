//
//  HangLopView.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import SwiftUI
import Combine
import FirebaseFirestore

struct HangLopView: View {
    @StateObject private var viewModel = HangLopListViewModel()
    @State private var showAddView = false
    
    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Đang tải...")
                } else if viewModel.hangLopList.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "building.2")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("Chưa có hãng lốp nào")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Text("Nhấn nút + để thêm hãng lốp mới")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                } else {
                    List {
                        ForEach(viewModel.hangLopList) { hangLop in
                            HStack {
                                Text(hangLop.ten)
                                    .font(.headline)
                                Spacer()
                                Text(hangLop.id.prefix(8))
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .monospaced()
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .navigationTitle("Hãng lốp")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showAddView = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                viewModel.loadHangLop()
            }
            .sheet(isPresented: $showAddView) {
                AddHangLopView()
            }
            .alert("Lỗi", isPresented: $viewModel.showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage)
            }
        }
    }
}

@MainActor
class HangLopListViewModel: ObservableObject {
    @Published var hangLopList: [HangLop] = []
    @Published var isLoading: Bool = false
    @Published var showError: Bool = false
    @Published var errorMessage: String = ""
    
    private let hangLopService = HangLopService()
    private var listener: ListenerRegistration?
    
    func loadHangLop() {
        isLoading = true
        
        // Sử dụng realtime listener để tự động cập nhật khi có thay đổi
        listener = hangLopService.observeHangLop { [weak self] result in
            Task { @MainActor [weak self] in
                guard let self = self else { return }
                self.isLoading = false
                switch result {
                case .success(let list):
                    // Sắp xếp theo tên để hiển thị đẹp hơn
                    self.hangLopList = list.sorted { $0.ten < $1.ten }
                case .failure(let error):
                    self.showError = true
                    self.errorMessage = "Không thể tải danh sách hãng lốp: \(error.localizedDescription)"
                }
            }
        }
    }
    
    deinit {
        listener?.remove()
    }
}

#Preview {
    HangLopView()
}

