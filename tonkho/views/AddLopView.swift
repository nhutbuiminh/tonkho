//
//  AddLopView.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import SwiftUI
import Combine

struct AddLopView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = AddLopViewModel()
    
    var body: some View {
        NavigationView {
            Form {
                Section("Thông tin cơ bản") {
                    TextField("Tên lốp", text: $viewModel.tenLop)
                    
                    HStack {
                        Text("Kích thước")
                        Spacer()
                        HStack(spacing: 8) {
                            TextField("D", value: $viewModel.D, format: .number)
                                .keyboardType(.numberPad)
                                .frame(width: 60)
                            Text("/")
                            TextField("C", value: $viewModel.C, format: .number)
                                .keyboardType(.numberPad)
                                .frame(width: 60)
                            Text("R")
                            TextField("R", value: $viewModel.R, format: .number)
                                .keyboardType(.numberPad)
                                .frame(width: 60)
                        }
                    }
                    
                    Picker("Hãng lốp", selection: $viewModel.selectedHangLopId) {
                        Text("Chọn hãng lốp").tag(Optional<String>(nil))
                        ForEach(viewModel.hangLopList) { hangLop in
                            Text(hangLop.ten).tag(Optional<String>(hangLop.id))
                        }
                    }
                    
                    TextField("Tuần sản xuất", text: $viewModel.tuanSanXuat)
                        .keyboardType(.default)
                }
                
                Section("Thông tin tồn kho") {
                    HStack {
                        Text("Số lượng tồn")
                        Spacer()
                        TextField("0", value: $viewModel.soLuongTon, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 100)
                    }
                    
                    Picker("Đơn vị tính", selection: $viewModel.dvt) {
                        ForEach(DonViTinh.allCases, id: \.self) { dvt in
                            Text(dvt.rawValue).tag(dvt.rawValue)
                        }
                    }
                    
                    DatePicker("Ngày nhập", selection: $viewModel.selectedDate, displayedComponents: .date)
                }
                
                Section("Thông tin giá") {
                    HStack {
                        Text("Giá nhập")
                        Spacer()
                        TextField("0", value: $viewModel.giaNhap, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 150)
                        Text("VNĐ")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("Giá bán")
                        Spacer()
                        TextField("0", value: $viewModel.giaBan, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 150)
                        Text("VNĐ")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Thêm lốp mới")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Hủy") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Lưu") {
                        viewModel.saveLop {
                            dismiss()
                        }
                    }
                    .disabled(!viewModel.isValid)
                }
            }
            .onAppear {
                viewModel.loadHangLop()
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
class AddLopViewModel: ObservableObject {
    @Published var tenLop: String = ""
    @Published var D: Int = 0
    @Published var C: Int = 0
    @Published var R: Int = 0
    @Published var selectedHangLopId: String? = nil
    @Published var soLuongTon: Int = 0
    @Published var selectedDate: Date = Date()
    @Published var tuanSanXuat: String = ""
    @Published var giaNhap: Int = 0
    @Published var giaBan: Int = 0
    @Published var dvt: String = "cái"
    
    @Published var hangLopList: [HangLop] = []
    @Published var showError: Bool = false
    @Published var errorMessage: String = ""
    
    private let lopService = LopService()
    private let hangLopService = HangLopService()
    
    var isValid: Bool {
        !tenLop.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && 
        D > 0 && 
        C > 0 && 
        R > 0 && 
        selectedHangLopId != nil && 
        !selectedHangLopId!.isEmpty
    }
    
    func loadHangLop() {
        hangLopService.getAllHangLop { [weak self] result in
            Task { @MainActor [weak self] in
                guard let self = self else { return }
                switch result {
                case .success(let list):
                    // Sắp xếp theo ID để hiển thị đẹp hơn
                    self.hangLopList = list.sorted { $0.id < $1.id }
                case .failure(let error):
                    self.showError = true
                    self.errorMessage = "Không thể tải danh sách hãng lốp: \(error.localizedDescription)"
                }
            }
        }
    }
    
    func saveLop(completion: @escaping () -> Void) {
        guard let hangLopId = selectedHangLopId, !hangLopId.isEmpty else {
            showError = true
            errorMessage = "Vui lòng chọn hãng lốp"
            return
        }
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy"
        let dateString = dateFormatter.string(from: selectedDate)
        
        let newLop = Lop(
            id: UUID().uuidString,
            tenLop: tenLop.trimmingCharacters(in: .whitespacesAndNewlines),
            D: D,
            C: C,
            R: R,
            hangLop: hangLopId,
            soLuongTon: soLuongTon,
            ngayNhap: dateString,
            tuanSanXuat: tuanSanXuat.trimmingCharacters(in: .whitespacesAndNewlines),
            giaNhap: giaNhap,
            giaBan: giaBan,
            dvt: dvt
        )
        
        lopService.addLop(newLop) { [weak self] result in
            Task { @MainActor [weak self] in
                guard let self = self else { return }
                switch result {
                case .success:
                    completion()
                case .failure(let error):
                    self.showError = true
                    self.errorMessage = "Không thể lưu lốp: \(error.localizedDescription)"
                }
            }
        }
    }
}

#Preview {
    AddLopView()
}

