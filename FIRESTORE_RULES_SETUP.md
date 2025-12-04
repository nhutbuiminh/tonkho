# Hướng dẫn cấu hình Firestore Rules

## Vấn đề
Lỗi "Missing or insufficient permissions" xảy ra khi Firestore rules chưa được cấu hình đúng trên Firebase Console.

## Giải pháp

### Cách 1: Deploy qua Firebase Console (Khuyến nghị)

1. **Mở Firebase Console:**
   - Truy cập: https://console.firebase.google.com
   - Chọn project: `tonkho-501a9`

2. **Vào Firestore Database:**
   - Click vào "Firestore Database" ở menu bên trái
   - Chọn tab "Rules"

3. **Copy và paste rules:**
   Copy nội dung sau và paste vào Rules editor:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Cho phép đọc và ghi tất cả documents trong collection 'lop'
    match /lop/{document=**} {
      allow read, write: if true;
    }
    
    // Cho phép đọc và ghi tất cả documents trong collection 'hangLop'
    match /hangLop/{document=**} {
      allow read, write: if true;
    }
    
    // Deny all other access
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

4. **Publish:**
   - Click nút "Publish" ở trên cùng
   - Đợi vài giây để rules được deploy

### Cách 2: Deploy qua Firebase CLI

1. **Cài đặt Firebase CLI (nếu chưa có):**
```bash
npm install -g firebase-tools
```

2. **Login vào Firebase:**
```bash
firebase login
```

3. **Init Firebase trong project (nếu chưa có firebase.json):**
```bash
cd /Users/doanhhd2/Documents/huge/tonkho
firebase init firestore
```
- Chọn project: `tonkho-501a9`
- Chọn file rules: `firestore.rules`
- Chọn file indexes: `firestore.indexes.json` (có thể bỏ qua)

4. **Deploy rules:**
```bash
firebase deploy --only firestore:rules
```

## Kiểm tra

Sau khi deploy, chạy lại app và kiểm tra:
- Màn hình danh sách lốp không còn lỗi permission
- Có thể thêm/sửa/xóa lốp và hãng lốp

## Lưu ý bảo mật

⚠️ **Cảnh báo:** Rules hiện tại cho phép tất cả người dùng đọc/ghi dữ liệu (`if true`). 
Đây chỉ phù hợp cho development/testing. 

Cho production, nên thêm authentication:
```javascript
match /lop/{document=**} {
  allow read, write: if request.auth != null;
}
```


