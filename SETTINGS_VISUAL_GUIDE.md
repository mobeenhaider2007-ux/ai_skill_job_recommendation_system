# Settings Screen - Visual Guide

## 🎨 Screen Layout

```
┌─────────────────────────────────────────────────────────┐
│ ← Settings                          [Preferences] ⚙️    │
├─────────────────────────────────────────────────────────┤
│                                                         │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ 👤  John Doe                    [⭐ Pro Member]    │ │
│ │     7 Skills                                        │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                         │
│ Profile Management                                      │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ ✏️  Edit Profile                              →    │ │
│ │     Update your personal information                │ │
│ ├─────────────────────────────────────────────────────┤ │
│ │ 🎓  Update Expertise                          →    │ │
│ │     Manage your skills and levels                   │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                         │
│ Preferences                                             │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ 🌙  Dark Mode                              [ON]    │ │
│ │     Toggle dark/light theme                         │ │
│ ├─────────────────────────────────────────────────────┤ │
│ │ 🔔  Notifications                          [ON]    │ │
│ │     Receive updates and alerts                      │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                         │
│ Data & Reports                                          │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ 📄  Export Career Profile                          │ │
│ │     Generate a PDF report of your skills           │ │
│ │                                                     │ │
│ │     [📥 Export as PDF]                             │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                         │
│ Security & Privacy                                      │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ 🔒  Privacy Policy                            →    │ │
│ │     Read our privacy policy                         │ │
│ ├─────────────────────────────────────────────────────┤ │
│ │ 🗑️  Clear All Data                            →    │ │
│ │     Delete all your data permanently                │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                         │
│ App Info                                                │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ ℹ️  Version                                         │ │
│ │     1.0.0                                           │ │
│ ├─────────────────────────────────────────────────────┤ │
│ │ ❓  Help & Support                            →    │ │
│ │     Get help and contact support                    │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                         │
│ ┌─────────────────────────────────────────────────────┐ │
│ │          [🚪 Logout]                               │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## 🎯 Feature Highlights

### 1. Profile Summary Card
```
┌─────────────────────────────────────────┐
│  👤                                     │
│  ╱ ╲   John Doe                        │
│ │   │  7 Skills                         │
│  ╲ ╱                                    │
│      [⭐ Pro Member]                    │
└─────────────────────────────────────────┘
```
- Gradient avatar circle
- User name in Poppins Bold
- Skill count
- Pro Member badge with gradient

---

### 2. PDF Export Feature (The "Wow" Feature)
```
┌─────────────────────────────────────────┐
│  📄  Export Career Profile              │
│      Generate a PDF report of your      │
│      skills and progress                │
│                                         │
│  ┌───────────────────────────────────┐  │
│  │  📥 Export as PDF                 │  │
│  └───────────────────────────────────┘  │
└─────────────────────────────────────────┘

        ↓ (User taps button)

┌─────────────────────────────────────────┐
│  📄  Export Career Profile              │
│      Generate a PDF report of your      │
│      skills and progress                │
│                                         │
│  ┌───────────────────────────────────┐  │
│  │  ⏳ Generating PDF...             │  │
│  └───────────────────────────────────┘  │
└─────────────────────────────────────────┘

        ↓ (After 3 seconds)

┌─────────────────────────────────────────┐
│  ✅ Success!                            │
│  Your AI Career Report has been         │
│  generated and saved!                   │
└─────────────────────────────────────────┘
```

---

### 3. Clear Data Dialog
```
Tap "Clear All Data" →

┌─────────────────────────────────────────┐
│                                         │
│         ⚠️                              │
│        ╱  ╲                             │
│       │ ⚠️ │                            │
│        ╲  ╱                             │
│                                         │
│     Clear All Data?                     │
│                                         │
│  This will delete all your data:        │
│  • Profile information                  │
│  • Skills and progress                  │
│  • Chat history                         │
│  • Settings                             │
│                                         │
│  ┌──────────┐  ┌──────────────────┐    │
│  │ Cancel   │  │ Clear Data       │    │
│  └──────────┘  └──────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

### 4. Logout Dialog
```
Tap "Logout" →

┌─────────────────────────────────────────┐
│                                         │
│         ⚠️                              │
│        ╱  ╲                             │
│       │ 🚪 │                            │
│        ╲  ╱                             │
│                                         │
│        Logout?                          │
│                                         │
│  Are you sure you want to logout?       │
│  Your data will be saved.               │
│                                         │
│  ┌──────────┐  ┌──────────────────┐    │
│  │ Cancel   │  │ Logout           │    │
│  └──────────┘  └──────────────────┘    │
│                                         │
└─────────────────────────────────────────┘
```

---

## 🎨 Color Scheme

### Icon Colors:
```
Profile Management:
├─ Edit Profile:      🟣 Purple (Primary)
└─ Update Expertise:  🟡 Gold (Accent)

Preferences:
├─ Dark Mode:         🟣 Purple (Primary)
└─ Notifications:     🟢 Green (Success)

Data & Reports:
└─ Export PDF:        🟡 Gold-Yellow Gradient

Security & Privacy:
├─ Privacy Policy:    🟣 Purple (Primary)
└─ Clear Data:        🔴 Red (Error)

App Info:
├─ Version:           🟣 Purple (Primary)
└─ Help & Support:    🟢 Green (Success)

Logout:               🔴 Red (Error)
```

---

## 📱 Navigation Flow

```
Dashboard
    │
    ├─ Settings Icon (Header) ⚙️
    │       │
    │       └─ Settings Screen
    │               │
    │               ├─ Edit Profile → Profile Screen
    │               ├─ Update Expertise → Profile Screen
    │               ├─ Dark Mode → Toggle + Snackbar
    │               ├─ Notifications → Toggle + Snackbar
    │               ├─ Export PDF → Loading → Success
    │               ├─ Privacy Policy → Snackbar
    │               ├─ Clear Data → Dialog → Login
    │               ├─ Help & Support → Snackbar
    │               └─ Logout → Dialog → Login
    │
    └─ Profile Icon (Header) 👤
            │
            └─ Profile Screen
```

---

## 🎭 Interactive Elements

### Toggle Switches:
```
OFF State:           ON State:
┌─────────┐         ┌─────────┐
│  ○──────│         │──────●  │
└─────────┘         └─────────┘
  Gray                 Colored
```

### Buttons:
```
Normal:                     Loading:
┌─────────────────┐        ┌─────────────────┐
│ 📥 Export PDF   │        │ ⏳ Generating...│
└─────────────────┘        └─────────────────┘
  Colored                    Gray + Spinner
```

### List Tiles:
```
┌─────────────────────────────────────┐
│ 🎨  Title                      →   │
│     Subtitle text here              │
└─────────────────────────────────────┘
  Icon   Text              Arrow
```

---

## 🎯 Access Points

### From Dashboard:
```
Dashboard Header:
┌─────────────────────────────────────┐
│ Assalam-o-Alaikum,                  │
│ John Doe                            │
│ [Flutter]              ⚙️  👤      │
└─────────────────────────────────────┘
                          ↑   ↑
                    Settings Profile
```

### Programmatic:
```dart
// Named route
Get.toNamed('/settings');

// Direct navigation
Get.to(() => const SettingsScreen());
```

---

## 💡 User Interactions

### 1. Toggle Dark Mode:
```
User taps switch → Switch animates → Snackbar appears

┌─────────────────────────────────────┐
│ 🌙 Dark Mode                        │
│ Dark mode enabled                   │
└─────────────────────────────────────┘
```

### 2. Export PDF:
```
User taps button → Button shows loading → Success snackbar

Step 1: Normal
[📥 Export as PDF]

Step 2: Loading (3 seconds)
[⏳ Generating PDF...]

Step 3: Success
┌─────────────────────────────────────┐
│ ✅ Success!                         │
│ Your AI Career Report has been      │
│ generated and saved!                │
└─────────────────────────────────────┘
```

### 3. Clear Data:
```
User taps → Dialog appears → User confirms → Data cleared → Login

[Clear All Data] → [Dialog] → [Clear] → [Snackbar] → [Login Screen]
```

### 4. Logout:
```
User taps → Dialog appears → User confirms → Logged out → Login

[Logout] → [Dialog] → [Logout] → [Snackbar] → [Login Screen]
```

---

## 🎨 Design Patterns

### GlassCard Effect:
```
┌─────────────────────────────────────┐
│ ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░ │
│ ░                                 ░ │
│ ░  Content with blur effect       ░ │
│ ░  Semi-transparent background    ░ │
│ ░  White border with low opacity  ░ │
│ ░                                 ░ │
│ ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░ │
└─────────────────────────────────────┘
```

### Icon Container:
```
┌─────┐
│ 🎨 │  ← Icon
└─────┘
  ↑
Colored background (20% opacity)
Rounded corners (10px)
```

### Gradient Badge:
```
┌──────────────┐
│ ⭐ Pro Member│  ← Gradient: Accent → Warning
└──────────────┘
```

---

## 📊 Spacing Guide

```
Vertical Spacing:
├─ Between sections: 24px
├─ After header: 0px (in scroll)
├─ Card padding: 20px
├─ List tile padding: 8px vertical
└─ Bottom padding: 40px

Horizontal Spacing:
├─ Screen padding: 20px
├─ Card padding: 20px
├─ List tile padding: 16px
└─ Icon-text gap: 12-16px
```

---

## 🎯 Typography Scale

```
Header:          24px, Bold, Poppins
Section Title:   16px, Bold, Poppins
Setting Title:   15px, Semi-Bold, Poppins
Subtitle:        12px, Regular, Poppins
Button:          15-16px, Bold, Poppins
Badge:           11px, Bold, Poppins
```

---

## ✨ Animation States

### PDF Export:
```
State 1: Ready
[📥 Export as PDF]

State 2: Loading
[⏳ Generating PDF...]
  ↓ (Spinner animates)

State 3: Complete
[📥 Export as PDF]
  + Success Snackbar
```

### Switch Toggle:
```
OFF → Tap → Animate → ON
 ○────────────────────●
```

### Dialog:
```
Closed → Tap → Fade In → Open
                ↓
         Scale animation
```

---

## 🎊 Summary

The Settings Screen features:

✅ **Premium Design**: Glassmorphic UI with modern aesthetics  
✅ **Comprehensive Features**: 8 settings options + logout  
✅ **Smooth Interactions**: Toggles, dialogs, snackbars  
✅ **Clear Hierarchy**: Organized sections with visual separation  
✅ **Consistent Theme**: AppColors and Poppins throughout  
✅ **User Feedback**: Snackbars for all actions  
✅ **Safe Actions**: Confirmation dialogs for destructive operations  

---

**Status:** ✅ Production Ready  
**Design Quality:** Premium  
**User Experience:** Excellent  

🚀 **Ready to provide users with a beautiful settings experience!**
