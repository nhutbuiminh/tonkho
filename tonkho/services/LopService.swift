//
//  LopService.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import Foundation
import FirebaseFirestore

class LopService {
    private let db = Firestore.firestore()
    private let collectionName = FirebaseManager.Collection.lop
    
    // Lấy tất cả lốp
    func getAllLop(completion: @escaping (Result<[Lop], Error>) -> Void) {
        db.collection(collectionName).getDocuments { snapshot, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let documents = snapshot?.documents else {
                completion(.success([]))
                return
            }
            
            var lopList: [Lop] = []
            for doc in documents {
                do {
                    var lop = try doc.data(as: Lop.self)
                    // Xử lý trường hợp hangLop có thể là Int (dữ liệu cũ) hoặc String
                    let data = doc.data()
                    if let hangLopInt = data["hangLop"] as? Int {
                        lop.hangLop = String(hangLopInt)
                    } else if let hangLopString = data["hangLop"] as? String {
                        lop.hangLop = hangLopString
                    }
                    // Xử lý trường hợp date (dữ liệu cũ) hoặc ngayNhap (dữ liệu mới)
                    if let dateOld = data["date"] as? String, lop.ngayNhap.isEmpty {
                        lop.ngayNhap = dateOld
                    } else if let ngayNhapNew = data["ngayNhap"] as? String {
                        lop.ngayNhap = ngayNhapNew
                    }
                    lopList.append(lop)
                } catch {
                    // Skip documents that can't be decoded
                    continue
                }
            }
            completion(.success(lopList))
        }
    }
    
    // Thêm lốp mới
    func addLop(_ lop: Lop, completion: @escaping (Result<String, Error>) -> Void) {
        do {
            let _ = try db.collection(collectionName).document(lop.id).setData(from: lop)
            completion(.success(lop.id))
        } catch {
            completion(.failure(error))
        }
    }
    
    // Cập nhật lốp
    func updateLop(_ lop: Lop, completion: @escaping (Result<Void, Error>) -> Void) {
        do {
            let _ = try db.collection(collectionName).document(lop.id).setData(from: lop, merge: true)
            completion(.success(()))
        } catch {
            completion(.failure(error))
        }
    }
    
    // Xóa lốp
    func deleteLop(id: String, completion: @escaping (Result<Void, Error>) -> Void) {
        db.collection(collectionName).document(id).delete { error in
            if let error = error {
                completion(.failure(error))
            } else {
                completion(.success(()))
            }
        }
    }
    
    // Lắng nghe thay đổi realtime
    func observeLop(completion: @escaping (Result<[Lop], Error>) -> Void) -> ListenerRegistration {
        return db.collection(collectionName).addSnapshotListener { snapshot, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let documents = snapshot?.documents else {
                completion(.success([]))
                return
            }
            
            var lopList: [Lop] = []
            for doc in documents {
                do {
                    var lop = try doc.data(as: Lop.self)
                    // Xử lý trường hợp hangLop có thể là Int (dữ liệu cũ) hoặc String
                    let data = doc.data()
                    if let hangLopInt = data["hangLop"] as? Int {
                        lop.hangLop = String(hangLopInt)
                    } else if let hangLopString = data["hangLop"] as? String {
                        lop.hangLop = hangLopString
                    }
                    // Xử lý trường hợp date (dữ liệu cũ) hoặc ngayNhap (dữ liệu mới)
                    if let dateOld = data["date"] as? String, lop.ngayNhap.isEmpty {
                        lop.ngayNhap = dateOld
                    } else if let ngayNhapNew = data["ngayNhap"] as? String {
                        lop.ngayNhap = ngayNhapNew
                    }
                    lopList.append(lop)
                } catch {
                    // Skip documents that can't be decoded
                    continue
                }
            }
            completion(.success(lopList))
        }
    }
}

