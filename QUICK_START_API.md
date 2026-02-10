# Quick Start - API Integration

## 🚀 Setup Steps

### 1. Install Dependencies
```bash
cd mobile
flutter pub get
```

### 2. Update API Base URL

Edit `lib/core/constants/api_constants.dart`:

**For Emulator:**
```dart
static const String baseUrl = 'http://10.0.2.2:3000/api/v1';
```

**For Physical Device:**
```dart
// Find your computer's IP address
// Mac: System Preferences > Network
// Windows: ipconfig
// Linux: ip addr

static const String baseUrl = 'http://YOUR_IP:3000/api/v1';
// Example: 'http://192.168.1.100:3000/api/v1'
```

### 3. Start Backend Server
```bash
cd backend
npm run dev
```

### 4. Run Flutter App
```bash
cd mobile
flutter run
```

---

## ✅ What's Working

- ✅ **API Service** - Complete with interceptors
- ✅ **Error Handling** - User-friendly messages
- ✅ **Token Management** - Secure storage & auto-refresh
- ✅ **Auth Flow** - Register, Login, Logout
- ✅ **Responsive Design** - Adapts to all screen sizes
- ✅ **Beautiful Fonts** - Playfair Display + Poppins
- ✅ **Animations** - Smooth transitions

---

## 🧪 Test the Integration

1. **Register:**
   - Open app → Register screen
   - Fill form → Submit
   - Should navigate to home

2. **Login:**
   - Use registered credentials
   - Should get tokens and navigate to home

3. **Check API:**
   - Open browser: `http://localhost:3000/api/v1/health`
   - Should see: `{"success":true,"message":"API is running"}`

---

## 🐛 Troubleshooting

### "Network Error"
- Check backend is running
- Verify API base URL is correct
- Check firewall settings

### "Connection Refused"
- Backend not running
- Wrong port number
- Wrong IP address

### "401 Unauthorized"
- Token expired (should auto-refresh)
- Invalid credentials
- Token not stored

---

## 📱 Next: Test on Device

1. Connect device via USB
2. Enable USB debugging
3. Find your computer's IP
4. Update API base URL
5. Run: `flutter run`

---

**Ready to test!** 🎉
