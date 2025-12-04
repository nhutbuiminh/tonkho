//
//  HangLopService.swift
//  tonkho
//
//  Created by Doanhhd2 on 4/12/25.
//

import Foundation
import FirebaseFirestore

class HangLopService {
    private let db = Firestore.firestore()
    private let collectionName = FirebaseManager.Collection.hangLop
    
    // Lấy tất cả hãng lốp
    func getAllHangLop(completion: @escaping (Result<[HangLop], Error>) -> Void) {
        db.collection(collectionName).getDocuments { snapshot, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let documents = snapshot?.documents else {
                completion(.success([]))
                return
            }
            
            var hangLopList: [HangLop] = []
            for doc in documents {
                do {
                    var hangLop = try doc.data(as: HangLop.self)
                    // Đảm bảo id được set từ document ID nếu không có trong data
                    if hangLop.id.isEmpty {
                        hangLop.id = doc.documentID
                    }
                    hangLopList.append(hangLop)
                } catch {
                    // Skip documents that can't be decoded
                    continue
                }
            }
            completion(.success(hangLopList))
        }
    }
    
    // Thêm hãng lốp mới
    func addHangLop(_ hangLop: HangLop, completion: @escaping (Result<String, Error>) -> Void) {
        // Sử dụng id của HangLop làm document ID
        do {
            let _ = try db.collection(collectionName).document(hangLop.id).setData(from: hangLop)
            completion(.success(hangLop.id))
        } catch {
            completion(.failure(error))
        }
    }
    
    // Cập nhật hãng lốp
    func updateHangLop(_ hangLop: HangLop, completion: @escaping (Result<Void, Error>) -> Void) {
        do {
            let _ = try db.collection(collectionName).document(hangLop.id).setData(from: hangLop, merge: true)
            completion(.success(()))
        } catch {
            completion(.failure(error))
        }
    }
    
    // Xóa hãng lốp
    func deleteHangLop(id: String, completion: @escaping (Result<Void, Error>) -> Void) {
        db.collection(collectionName).document(id).delete { error in
            if let error = error {
                completion(.failure(error))
            } else {
                completion(.success(()))
            }
        }
    }
    
    // Lắng nghe thay đổi realtime
    func observeHangLop(completion: @escaping (Result<[HangLop], Error>) -> Void) -> ListenerRegistration {
        return db.collection(collectionName).addSnapshotListener { snapshot, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let documents = snapshot?.documents else {
                completion(.success([]))
                return
            }
            
            var hangLopList: [HangLop] = []
            for doc in documents {
                do {
                    var hangLop = try doc.data(as: HangLop.self)
                    // Đảm bảo id được set từ document ID nếu không có trong data
                    if hangLop.id.isEmpty {
                        hangLop.id = doc.documentID
                    }
                    hangLopList.append(hangLop)
                } catch {
                    // Skip documents that can't be decoded
                    continue
                }
            }
            completion(.success(hangLopList))
        }
    }
}

