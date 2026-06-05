# Navigation Guide - Professional Screens

## 🗺️ App Navigation Flow

```
┌─────────────────────────────────────────────────────────────┐
│                      LOGIN SCREEN                           │
│  - Enter Name                                               │
│  - Enter Skills (comma-separated)                           │
│  - Upload CV (mock parser)                                  │
└─────────────────────┬───────────────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────────────┐
│                   DASHBOARD SCREEN                          │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  👤 Header (Name, Primary Skill, Profile Button)   │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  📊 Career Readiness Progress Card                  │   │
│  │  - Circular progress indicator                      │   │
│  │  - Match statistics                                 │   │
│  │  - "View All Jobs" button                           │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  🚀 PROFESSIONAL TOOLS (NEW!)                       │   │
│  │                                                      │   │
│  │  ┌──────────────────┐  ┌──────────────────┐        │   │
│  │  │ AI Interview     │  │ Career Analytics │        │   │
│  │  │ Prep             │  │                  │        │   │
│  │  │ 🧠 Practice      │  │ 📊 Skill insights│        │   │
│  │  │ questions        │  │                  │        │   │
│  │  └────────┬─────────┘  └────────┬─────────┘        │   │
│  │           │                     │                   │   │
│  │           ▼                     ▼                   │   │
│  │  ┌────────────────────────────────────────┐        │   │
│  │  │ Learning Roadmap                       │        │   │
│  │  │ 🗺️ Step-by-step learning paths        │        │   │
│  │  └────────┬───────────────────────────────┘        │   │
│  │           │                                         │   │
│  └───────────┼─────────────────────────────────────────┘   │
│              │                                             │
│  ┌───────────┴─────────────────────────────────────────┐   │
│  │  📈 Stats Grid (My Skills, Perfect, Partial)       │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  🏢 Companies Looking for You                       │   │
│  │  - Horizontal scrollable company cards              │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  💼 AI Recommended Jobs                             │   │
│  │  - Top 3 job cards with match percentages           │   │
│  │  - "See All →" button                               │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 📱 Screen Details

### 1️⃣ AI Interview Prep Screen

**Access:** Dashboard → "AI Interview Prep" card

```
┌─────────────────────────────────────────────────────────────┐
│  ← AI Interview Prep                    [AI Powered 🧠]    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  💡 Practice Makes Perfect                          │   │
│  │  Prepare for interviews on your missing skills      │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ⚠️ Flutter                              [5 Questions]     │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  Q: What is the difference between StatelessWidget  │   │
│  │     and StatefulWidget?                             │   │
│  │                                                      │   │
│  │  [Beginner] [Technical]                             │   │
│  │                                                      │   │
│  │  Key Points to Cover:                               │   │
│  │  • StatelessWidget is immutable                     │   │
│  │  • StatefulWidget can change state                  │   │
│  │  • Use cases for each                               │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  [More questions for each missing skill...]                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

**Features:**
- Questions grouped by skill
- Difficulty badges (Beginner/Intermediate/Advanced)
- Category badges (Technical/Behavioral/Practical)
- Key points to cover in answers
- Color-coded difficulty levels
- Empty state if no missing skills

---

### 2️⃣ Career Analytics Screen

**Access:** Dashboard → "Career Analytics" card

```
┌─────────────────────────────────────────────────────────────┐
│  ← Career Analytics                        [Insights 📊]    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  📊 Skill Distribution                              │   │
│  │  Your skills across domains                         │   │
│  │                                                      │   │
│  │              ╭─────────╮                            │   │
│  │          ╭───┤   40%   ├───╮                        │   │
│  │      ╭───┤   ╰─────────╯   ├───╮                    │   │
│  │  ╭───┤ 25%               15% ├───╮                  │   │
│  │  │   ╰───────────────────────╯   │                  │   │
│  │  │          PIE CHART            │                  │   │
│  │  ╰───────────────────────────────╯                  │   │
│  │                                                      │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  Domain Breakdown                                   │   │
│  │                                                      │   │
│  │  🟣 Mobile Development        3 skills    [40%]     │   │
│  │     Flutter, Dart, React Native                     │   │
│  │                                                      │   │
│  │  🟢 Web Development          2 skills    [25%]     │   │
│  │     JavaScript, HTML                                │   │
│  │                                                      │   │
│  │  🟡 Backend                  1 skill     [15%]     │   │
│  │     Python                                          │   │
│  │                                                      │   │
│  │  [More domains...]                                  │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌──────────────────┐  ┌──────────────────┐              │
│  │ Total Skills     │  │ Domains          │              │
│  │ ⭐ 7             │  │ 📁 3             │              │
│  └──────────────────┘  └──────────────────┘              │
│                                                             │
│  ┌──────────────────┐  ┌──────────────────┐              │
│  │ Job Matches      │  │ Perfect Fits     │              │
│  │ 💼 5             │  │ ✅ 2             │              │
│  └──────────────────┘  └──────────────────┘              │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

**Features:**
- Interactive pie chart
- 6 domain categories with colors
- Skill count and percentage per domain
- Individual skill tags
- Stats grid with key metrics
- Automatic skill categorization

---

### 3️⃣ Learning Roadmap Timeline Screen

**Access:** Dashboard → "Learning Roadmap" card

```
┌─────────────────────────────────────────────────────────────┐
│  ← Learning Roadmap                      [Your Path 🗺️]    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  🎓 Step-by-Step Learning                           │   │
│  │  Follow curated paths to master missing skills      │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │  🚩 Flutter                                         │   │
│  │  [3-4 months] [Intermediate]                        │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ①─────┐                                                   │
│  │     │  ┌─────────────────────────────────────────┐     │
│  │     └──│ 1. Master Dart & Flutter Basics         │     │
│  │        │ Learn Dart language fundamentals        │     │
│  │        │ [4-6 weeks]                             │     │
│  │        │                                         │     │
│  │        │ Learning Resources:                     │     │
│  │        │                                         │     │
│  │        │ ▶️ Flutter Tutorial - freeCodeCamp      │     │
│  │        │    by freeCodeCamp [FREE] 🔗           │     │
│  │        │                                         │     │
│  │        │ 📚 Flutter in Action                    │     │
│  │        │    by Eric Windmill [PAID] 🔗          │     │
│  │        │                                         │     │
│  │        │ 🎓 Flutter Bootcamp                     │     │
│  │        │    by Angela Yu [PAID] 🔗              │     │
│  │        │                                         │     │
│  │        │ 📖 Official Documentation [FREE] 🔗     │     │
│  │        └─────────────────────────────────────────┘     │
│  │                                                         │
│  ②─────┐                                                   │
│  │     │  ┌─────────────────────────────────────────┐     │
│  │     └──│ 2. Build Real-World Projects            │     │
│  │        │ Create production-ready apps            │     │
│  │        │ [6-8 weeks]                             │     │
│  │        │                                         │     │
│  │        │ [Resources...]                          │     │
│  │        └─────────────────────────────────────────┘     │
│  │                                                         │
│  ③─────┐                                                   │
│  │     │  ┌─────────────────────────────────────────┐     │
│  │     └──│ 3. Advanced Topics & Deployment         │     │
│  │        │ Master advanced concepts                │     │
│  │        │ [2-4 weeks]                             │     │
│  │        │                                         │     │
│  │        │ [Resources...]                          │     │
│  │        └─────────────────────────────────────────┘     │
│                                                             │
│  [More skill roadmaps...]                                  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

**Features:**
- Vertical timeline with numbered steps
- Skill header with time estimate and difficulty
- 3 progressive learning steps per skill
- Multiple resources per step:
  - YouTube videos (red icon)
  - Books (brown icon)
  - Courses (purple icon)
  - Documentation (blue icon)
  - Websites (green icon)
- FREE/PAID indicators
- Author attribution
- Clickable links that open in browser
- Empty state if no missing skills

---

## 🎨 Design Patterns

### Color Coding

**Difficulty Levels:**
- 🟢 Beginner: Green (#22C55E)
- 🟡 Intermediate: Yellow (#FBBF24)
- 🔴 Advanced: Red (#EF4444)

**Resource Types:**
- 🔴 YouTube: Red (#FF0000)
- 🟤 Books: Brown (#8B4513)
- 🟣 Courses: Purple (#9333EA)
- 🔵 Documentation: Blue (#3B82F6)
- 🟢 Websites: Green (#10B981)

**Domains:**
- 🟣 Mobile Development: Purple (#6C63FF)
- 🟢 Web Development: Green (#22C55E)
- 🟡 Backend: Yellow (#FBBF24)
- 🔴 Cloud & DevOps: Red (#EF4444)
- 🟣 Data & AI: Purple (#8B5CF6)
- 🔵 Tools & Others: Cyan (#06B6D4)

---

## 🔄 Navigation Patterns

### From Dashboard:
```
Dashboard
  ├─→ AI Interview Prep Screen
  │     └─→ Back to Dashboard
  │
  ├─→ Career Analytics Screen
  │     └─→ Back to Dashboard
  │
  └─→ Learning Roadmap Screen
        └─→ Back to Dashboard
```

### All Navigation:
- Uses GetX: `Get.to(() => ScreenName())`
- Back button: `Get.back()`
- No navigation stack issues
- Smooth transitions

---

## 📊 Data Flow

```
User Skills (from AuthController)
         │
         ▼
RecommendController
         │
         ├─→ Job Recommendations
         │   └─→ Missing Skills Calculation
         │
         ├─→ Interview Questions
         │   └─→ InterviewQuestion.generateQuestionsForSkill()
         │
         ├─→ Skill Analytics
         │   └─→ Domain Categorization
         │
         └─→ Learning Roadmaps
             └─→ CareerRoadmap.getRoadmapForSkill()
```

---

## 🎯 User Journey

1. **Login** → Enter skills
2. **Dashboard** → See overview
3. **Professional Tools** → Choose a tool:
   - **Interview Prep**: Practice for jobs
   - **Analytics**: Understand skill distribution
   - **Roadmap**: Learn missing skills
4. **Take Action** → Click resources, practice questions
5. **Return** → Back to dashboard
6. **Repeat** → Continuous improvement

---

## 💡 Tips for Users

### AI Interview Prep:
- Review questions for each missing skill
- Practice answering with key points
- Focus on beginner questions first
- Use as interview preparation

### Career Analytics:
- Check which domains you're strong in
- Identify gaps in your skill portfolio
- Balance skills across domains
- Track progress over time

### Learning Roadmap:
- Follow steps in order (1 → 2 → 3)
- Start with FREE resources
- Click links to open in browser
- Complete one skill before moving to next
- Track your learning progress

---

## 🚀 Quick Access

**From Dashboard:**
1. Scroll to "🚀 Professional Tools"
2. Tap any card
3. Explore features
4. Use back button to return

**Direct Navigation (for developers):**
```dart
// Interview Prep
Get.to(() => const InterviewPrepScreen());

// Analytics
Get.to(() => const CareerAnalyticsScreen());

// Roadmap
Get.to(() => const LearningRoadmapScreen());
```

---

**Last Updated:** April 28, 2026
**Status:** ✅ Fully Functional
**Navigation:** ✅ All Routes Working
