# Font Guide - Spiritual Mantra App

## 🎨 Selected Fonts

### 1. **Playfair Display** (Primary - Headlines)
- **Style:** Elegant serif
- **Usage:** App name, headlines, mantra titles, spiritual content
- **Why:** Classic, elegant, perfect for spiritual/religious content
- **Feel:** Sacred, traditional, sophisticated

**Example Usage:**
```dart
Text(
  'Spiritual Mantra',
  style: AppTextStyles.headlineLarge(context),
)
```

### 2. **Poppins** (Secondary - Body Text)
- **Style:** Modern sans-serif
- **Usage:** Body text, buttons, labels, forms
- **Why:** Clean, highly readable, modern
- **Feel:** Clean, accessible, professional

**Example Usage:**
```dart
Text(
  'Welcome to your spiritual journey',
  style: AppTextStyles.bodyLarge(context),
)
```

### 3. **Noto Sans Devanagari** (Sanskrit/Hindi)
- **Style:** Devanagari script support
- **Usage:** Hindi mantras, Sanskrit text
- **Why:** Excellent Unicode support for Devanagari script
- **Feel:** Authentic, readable

**Example Usage:**
```dart
Text(
  'ॐ नमः शिवाय',
  style: AppTextStyles.sanskritText(context),
)
```

---

## 📱 Responsive Font Sizing

All fonts automatically scale based on screen size:

- **Small Phones (< 360px):** 90% of base size
- **Normal Phones (360-600px):** 100% of base size
- **Tablets (600-900px):** 110% of base size
- **Large/Desktop (> 900px):** 120% of base size

---

## 🎯 Font Hierarchy

1. **Display** - Playfair Display (57px, 45px, 36px)
2. **Headline** - Playfair Display (32px, 28px, 24px)
3. **Title** - Poppins (22px, 16px, 14px)
4. **Body** - Poppins (16px, 14px, 12px)
5. **Label** - Poppins (14px, 12px, 11px)

---

## 💡 Usage Tips

1. **Use Playfair Display** for:
   - App name/logo
   - Screen titles
   - Mantra text
   - Spiritual quotes
   - Important headings

2. **Use Poppins** for:
   - Body text
   - Form labels
   - Button text
   - Navigation
   - Descriptions

3. **Use Noto Sans Devanagari** for:
   - Hindi text
   - Sanskrit mantras
   - Devanagari script content

---

## ✅ Fonts Are Automatically Loaded

Google Fonts package handles font loading automatically. No manual setup needed!

---

**Your app now has beautiful, spiritual-themed fonts!** 🙏
