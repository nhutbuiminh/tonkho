//
//  LopListView.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import SwiftUI
import Combine
import FirebaseFirestore

struct LopListView: View {
    @StateObject private var viewModel = LopListViewModel()
    @State private var showAddView = false
    
    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Đang tải...")
                } else if viewModel.lopList.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "circle.grid.2x2")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("Chưa có lốp nào")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Text("Nhấn nút + để thêm lốp mới")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                } else {
                    List {
                        ForEach(viewModel.lopList) { lop in
                            VStack(alignment: .leading, spacing: 8) {
                                Text(lop.tenLop)
                                    .font(.headline)
                                Text("Kích thước: \(lop.D)/\(lop.C)R\(lop.R)")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                HStack {
                                    Text("Tồn: \(lop.soLuongTon) \(lop.dvt)")
                                    Spacer()
                                    Text("Giá bán: \(formatCurrency(lop.giaBan))")
                                        .foregroundColor(.green)
                                }
                                .font(.caption)
                                
                                if !lop.ngayNhap.isEmpty {
                                    Text("Ngày nhập: \(lop.ngayNhap)")
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .navigationTitle("Danh sách lốp")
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
                viewModel.loadLop()
            }
            .sheet(isPresented: $showAddView) {
                AddLopView()
            }
            .alert("Lỗi", isPresented: $viewModel.showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage)
            }
        }
    }
    
    private func formatCurrency(_ amount: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "vi_VN")
        return formatter.string(from: NSNumber(value: amount)) ?? "\(amount)"
    }
}

@MainActor
class LopListViewModel: ObservableObject {
    @Published var lopList: [Lop] = []
    @Published var isLoading: Bool = false
    @Published var showError: Bool = false
    @Published var errorMessage: String = ""
    
    private let lopService = LopService()
    private var listener: ListenerRegistration?
    
    func loadLop() {
        isLoading = true
        
        // Sử dụng realtime listener để tự động cập nhật khi có thay đổi
        listener = lopService.observeLop { [weak self] result in
            Task { @MainActor [weak self] in
                guard let self = self else { return }
                self.isLoading = false
                switch result {
                case .success(let list):
                    self.lopList = list
                case .failure(let error):
                    self.showError = true
                    self.errorMessage = "Không thể tải danh sách lốp: \(error.localizedDescription)"
                }
            }
        }
    }
    
    deinit {
        listener?.remove()
    }
}

#Preview {
    LopListView()
}

