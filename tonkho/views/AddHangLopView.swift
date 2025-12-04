//
//  AddHangLopView.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import SwiftUI
import Combine

struct AddHangLopView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = AddHangLopViewModel()
    
    var body: some View {
        NavigationView {
            Form {
                Section("Thông tin hãng lốp") {
                    TextField("Tên hãng lốp", text: $viewModel.ten)
                        .autocapitalization(.words)
                }
            }
            .navigationTitle("Thêm hãng lốp")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Hủy") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Lưu") {
                        viewModel.saveHangLop {
                            dismiss()
                        }
                    }
                    .disabled(!viewModel.isValid)
                }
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
class AddHangLopViewModel: ObservableObject {
    @Published var ten: String = ""
    @Published var showError: Bool = false
    @Published var errorMessage: String = ""
    
    private let hangLopService = HangLopService()
    
    var isValid: Bool {
        !ten.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    func saveHangLop(completion: @escaping () -> Void) {
        guard isValid else {
            showError = true
            errorMessage = "Vui lòng nhập tên hãng lốp"
            return
        }
        
        // Tự động tạo ID bằng UUID
        let newHangLop = HangLop(id: UUID().uuidString, ten: ten.trimmingCharacters(in: .whitespacesAndNewlines))
        
        hangLopService.addHangLop(newHangLop) { [weak self] result in
            Task { @MainActor [weak self] in
                guard let self = self else { return }
                switch result {
                case .success:
                    completion()
                case .failure(let error):
                    self.showError = true
                    self.errorMessage = "Không thể lưu hãng lốp: \(error.localizedDescription)"
                }
            }
        }
    }
}

#Preview {
    AddHangLopView()
}
