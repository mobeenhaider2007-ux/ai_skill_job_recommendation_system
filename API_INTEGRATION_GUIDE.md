# API Integration Guide - JSearch & Adzuna

## 📡 Overview

Your AI Skill Job Recommendation System integrates with **TWO** powerful job search APIs:

1. **JSearch API** (via RapidAPI) - Primary source
2. **Adzuna API** - Fallback source

### Smart Fallback System
```
JSearch API (Try First)
    ↓ (if fails)
Adzuna API (Fallback)
    ↓ (if fails)
Cached Data (Last Resort)
```

---

## 🔑 API Setup Instructions

### 1. JSearch API (RapidAPI)

**Step 1: Get API Key**
1. Go to [RapidAPI JSearch](https://rapidapi.com/letscrape-6bRBa3QguO5/api/jsearch)
2. Sign up / Log in
3. Subscribe to a plan:
   - **Free Plan**: 2,500 requests/month
   - **Basic Plan**: $9.99/month - 10,000 requests
   - **Pro Plan**: $49.99/month - 100,000 requests
4. Copy your API key from the dashboard

**Step 2: Add to Project**
Open `lib/core/api_config.dart` and replace:
```dart
static const String jSearchApiKey = 'YOUR_RAPIDAPI_KEY_HERE';
```
With:
```dart
static const String jSearchApiKey = 'your-actual-api-key-here';
```

### 2. Adzuna API

**Step 1: Get API Credentials**
1. Go to [Adzuna Developer Portal](https://developer.adzuna.com/)
2. Sign up for a free account
3. Create a new application
4. Copy your **App ID** and **App Key**
5. **Free Plan**: 1,000 requests/month

**Step 2: Add to Project**
Open `lib/core/api_config.dart` and replace:
```dart
static const String adzunaAppId = 'YOUR_ADZUNA_APP_ID';
static const String adzunaAppKey = 'YOUR_ADZUNA_APP_KEY';
```
With:
```dart
static const String adzunaAppId = 'your-app-id-here';
static const String adzunaAppKey = 'your-app-key-here';
```

---

## 🌍 Location Configuration

### Current Settings
```dart
// Default location for job searches
static const String defaultLocation = 'Pakistan';

// Adzuna country code
static const String adzunaCountry = 'pk'; // Pakistan
```

### Supported Adzuna Country Codes
```
'us' - United States
'gb' - United Kingdom
'ca' - Canada
'au' - Australia
'de' - Germany
'in' - India
'pk' - Pakistan
'sg' - Singapore
'ae' - UAE
```

### How to Change Default Location

**Option 1: Change in API Config**
```dart
// lib/core/api_config.dart
static const String defaultLocation = 'United States';
static const String adzunaCountry = 'us';
```

**Option 2: Use User's Location Preference**
The app already uses the user's selected location from login/settings!

---

## 📊 How It Works

### 1. User Adds Skills
```
User selects: ["Flutter", "Dart", "Firebase"]
```

### 2. Smart Query Building
```dart
Skills → Query Conversion:
- "Flutter" → "Flutter Developer"
- "Python" → "Python Developer"
- "AWS" → "AWS Cloud Engineer"
- "Machine Learning" → "Machine Learning Engineer"
```

### 3. API Call Flow
```
Step 1: Try JSearch API
  ├─ Build query: "Flutter Developer in Pakistan"
  ├─ Send request to JSearch
  ├─ Parse response
  └─ If successful → Return jobs ✅

Step 2: If JSearch fails, try Adzuna
  ├─ Build query: "Flutter Developer"
  ├─ Send request to Adzuna
  ├─ Parse response
  └─ If successful → Return jobs ✅

Step 3: If both fail, use cache
  └─ Load cached jobs from storage ✅
```

### 4. AI Processing
```
Raw API Jobs
    ↓
AI Keyword Extraction
    ↓
Skill Matching
    ↓
Match Percentage Calculation
    ↓
Filtered & Sorted Results
```

---

## 🔧 API Configuration Options

### Request Settings
```dart
// Number of jobs per request
static const int resultsPerPage = 20;

// Timeout for API requests
static const int requestTimeoutSeconds = 15;

// Cache validity duration
static const int cacheValidityMinutes = 60;
```

### Customization Examples

**Get More Jobs Per Request:**
```dart
static const int resultsPerPage = 50; // Increase from 20 to 50
```

**Increase Timeout for Slow Networks:**
```dart
static const int requestTimeoutSeconds = 30; // Increase from 15 to 30
```

**Longer Cache Duration:**
```dart
static const int cacheValidityMinutes = 120; // 2 hours instead of 1
```

---

## 📋 API Response Mapping

### JSearch API Response
```json
{
  "data": [
    {
      "job_title": "Senior Flutter Developer",
      "employer_name": "Google",
      "job_description": "Build amazing mobile apps...",
      "job_city": "Karachi",
      "job_country": "Pakistan",
      "job_min_salary": 120000,
      "job_max_salary": 180000,
      "job_salary_currency": "USD",
      "job_is_remote": true,
      "employer_logo": "https://...",
      "job_apply_link": "https://...",
      "job_posted_at_datetime_utc": "2026-04-28T10:00:00Z"
    }
  ]
}
```

**Mapped to JobModel:**
```dart
JobModel(
  title: "Senior Flutter Developer",
  company: "Google",
  location: "Karachi",
  salary: "USD 120K - 180K",
  isRemote: true,
  logoUrl: "https://...",
  applyUrl: "https://...",
  sourceApi: "JSearch",
  postedDate: "2026-04-28T10:00:00Z",
)
```

### Adzuna API Response
```json
{
  "results": [
    {
      "title": "Flutter Developer",
      "company": {
        "display_name": "Systems Limited"
      },
      "description": "We are looking for...",
      "location": {
        "display_name": "Lahore, Pakistan"
      },
      "salary_min": 150000,
      "salary_max": 250000,
      "redirect_url": "https://...",
      "created": "2026-04-25T08:30:00Z"
    }
  ]
}
```

**Mapped to JobModel:**
```dart
JobModel(
  title: "Flutter Developer",
  company: "Systems Limited",
  location: "Lahore, Pakistan",
  salary: "PKR 150K - 250K",
  isRemote: false,
  applyUrl: "https://...",
  sourceApi: "Adzuna",
  postedDate: "2026-04-25T08:30:00Z",
)
```

---

## 🎯 Skill-to-Query Mapping

The system intelligently converts skills to job search queries:

```dart
Skill Input          → Search Query
─────────────────────────────────────────
"Flutter"            → "Flutter Developer"
"Python"             → "Python Developer"
"React Native"       → "React Native Developer"
"AWS"                → "AWS Cloud Engineer"
"Docker"             → "DevOps Engineer"
"Kubernetes"         → "DevOps Engineer"
"Machine Learning"   → "Machine Learning Engineer"
"TensorFlow"         → "AI Engineer"
"Figma"              → "UI/UX Designer"
"UI Design"          → "UI/UX Designer"
"SQL"                → "Database Developer"
"Node.js"            → "Node.js Developer"
"React"              → "React Developer"
"Java"               → "Java Developer"
"Swift"              → "iOS Developer"
```

**Default Fallback:**
```dart
Unknown Skill → "{Skill} Developer"
Example: "Blockchain" → "Blockchain Developer"
```

---

## 💰 API Pricing Comparison

### JSearch (RapidAPI)
| Plan | Requests/Month | Price | Best For |
|------|---------------|-------|----------|
| **Free** | 2,500 | $0 | Testing |
| **Basic** | 10,000 | $9.99 | Small apps |
| **Pro** | 100,000 | $49.99 | Production |
| **Ultra** | 500,000 | $199.99 | Enterprise |

### Adzuna
| Plan | Requests/Month | Price | Best For |
|------|---------------|-------|----------|
| **Free** | 1,000 | $0 | Testing |
| **Paid** | Custom | Contact | Production |

### Recommended Setup
```
Development: Free plans (both APIs)
Production: JSearch Basic + Adzuna Free
High Traffic: JSearch Pro + Adzuna Paid
```

---

## 🔍 Testing the APIs

### Test Without Real API Keys
The app has a **cache system** that works offline:
1. First run with valid API keys
2. Jobs are cached locally
3. Subsequent runs work without internet
4. Cache lasts 60 minutes

### Test with Mock Data
If you don't have API keys yet, the app will:
1. Try JSearch → Fail
2. Try Adzuna → Fail
3. Load cached data → Success (if available)
4. Show error → If no cache

### Verify API Integration
```dart
// Check which API is being used
print(recommendController.dataSource.value);
// Output: "JSearch", "Adzuna", or "Cache"

// Check if using cached data
print(recommendController.isUsingCache.value);
// Output: true or false

// Check for API errors
print(recommendController.apiError.value);
// Output: Error message or empty string
```

---

## 🚨 Error Handling

### API Errors
```dart
// JSearch fails
"JSearch API error: 401" → Invalid API key
"JSearch API error: 429" → Rate limit exceeded
"JSearch API error: 500" → Server error

// Adzuna fails
"Adzuna API error: 401" → Invalid credentials
"Adzuna API error: 429" → Rate limit exceeded

// Both fail
"Could not fetch live jobs. Showing cached data."
```

### User Experience
```
API Error → User sees:
├─ Cached jobs (if available)
├─ "Offline Mode" indicator
├─ "Retry" button
└─ Last updated timestamp
```

---

## 📱 User Interface Indicators

### Data Source Badge
```
┌─────────────────────────────┐
│ 📊 Job Recommendations      │
│ Source: JSearch ✅          │ ← Live data
└─────────────────────────────┘

┌─────────────────────────────┐
│ 📊 Job Recommendations      │
│ Source: Cache ⚠️           │ ← Offline mode
└─────────────────────────────┘
```

### Offline Mode Banner
```
┌─────────────────────────────┐
│ ⚠️ Offline Mode             │
│ Showing cached jobs         │
│ Last updated: 2 hours ago   │
│ [Retry Connection]          │
└─────────────────────────────┘
```

---

## 🔧 Troubleshooting

### Problem: No jobs showing
**Solution:**
1. Check API keys are correct
2. Check internet connection
3. Check API rate limits
4. Look at console logs for errors

### Problem: "Invalid API key" error
**Solution:**
1. Verify API key in `api_config.dart`
2. Check for extra spaces or quotes
3. Regenerate API key if needed

### Problem: "Rate limit exceeded"
**Solution:**
1. Wait for rate limit to reset
2. Upgrade to higher plan
3. Use cached data temporarily

### Problem: Jobs not matching skills
**Solution:**
1. AI engine extracts skills from descriptions
2. Check if job descriptions contain skill keywords
3. Adjust skill-to-query mapping if needed

---

## 📊 Monitoring API Usage

### Track API Calls
```dart
// In job_api_service.dart, add logging:
print('🔍 Searching JSearch for: $query');
print('✅ JSearch returned ${jobs.length} jobs');
print('⚠️ JSearch failed, trying Adzuna...');
print('✅ Adzuna returned ${jobs.length} jobs');
```

### Monitor Rate Limits
```
JSearch: Check RapidAPI dashboard
Adzuna: Check Adzuna developer portal
```

---

## 🚀 Optimization Tips

### 1. Reduce API Calls
```dart
// Cache jobs for longer
static const int cacheValidityMinutes = 120; // 2 hours

// Only refresh when skills change
// (Already implemented in RecommendController)
```

### 2. Batch Requests
```dart
// Request more jobs per call
static const int resultsPerPage = 50;
```

### 3. Smart Caching
```dart
// Cache by skill combination
// (Already implemented in CacheService)
```

---

## 📝 Summary

### Current Setup
✅ **JSearch API** - Primary source (needs API key)
✅ **Adzuna API** - Fallback source (needs credentials)
✅ **Smart Fallback** - Automatic switching
✅ **Cache System** - Offline support
✅ **Location Filtering** - User preference based
✅ **AI Processing** - Skill extraction & matching

### To Get Started
1. Get JSearch API key from RapidAPI
2. Get Adzuna credentials from developer portal
3. Add keys to `lib/core/api_config.dart`
4. Run the app and test!

### Files to Configure
- `lib/core/api_config.dart` - Add your API keys here
- `lib/services/job_api_service.dart` - API integration logic
- `lib/controllers/recommend_controller.dart` - Handles API calls

---

**Status**: ✅ APIs Integrated
**Configuration**: ⚠️ Needs API Keys
**Fallback**: ✅ Cache System Ready
**Location**: ✅ User Preference Supported
