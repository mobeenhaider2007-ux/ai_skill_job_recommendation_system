# API Quick Setup Guide

## 🚀 5-Minute Setup

### Step 1: Get JSearch API Key (2 minutes)

1. Go to: https://rapidapi.com/letscrape-6bRBa3QguO5/api/jsearch
2. Click **"Sign Up"** (or Log In)
3. Click **"Subscribe to Test"**
4. Choose **"Basic"** plan (Free - 2,500 requests/month)
5. Copy your **API Key** from the dashboard

### Step 2: Get Adzuna Credentials (2 minutes)

1. Go to: https://developer.adzuna.com/
2. Click **"Register"**
3. Fill in your details
4. Create a new application
5. Copy your **App ID** and **App Key**

### Step 3: Add to Project (1 minute)

Open `lib/core/api_config.dart` and update:

```dart
// ─── JSearch (RapidAPI) ───────────────────────────────────────────
static const String jSearchApiKey = 'paste-your-rapidapi-key-here';

// ─── Adzuna API ──────────────────────────────────────────────────
static const String adzunaAppId = 'paste-your-app-id-here';
static const String adzunaAppKey = 'paste-your-app-key-here';
```

### Step 4: Test It! ✅

Run the app:
```bash
flutter run
```

You should see:
- ✅ Live jobs from JSearch API
- ✅ "Source: JSearch" indicator
- ✅ Real company logos
- ✅ Apply links working

---

## 🔧 Configuration Options

### Change Default Location

**For Pakistan (Current):**
```dart
static const String defaultLocation = 'Pakistan';
static const String adzunaCountry = 'pk';
```

**For United States:**
```dart
static const String defaultLocation = 'United States';
static const String adzunaCountry = 'us';
```

**For United Kingdom:**
```dart
static const String defaultLocation = 'United Kingdom';
static const String adzunaCountry = 'gb';
```

### Get More Jobs Per Request

```dart
static const int resultsPerPage = 50; // Default: 20
```

### Increase Cache Duration

```dart
static const int cacheValidityMinutes = 120; // Default: 60 (1 hour)
```

---

## 🧪 Testing Without API Keys

If you don't have API keys yet:

1. **First Run**: App will show error
2. **Use Mock Data**: Uncomment mock data in `recommend_controller.dart`
3. **Use Cache**: If you had API keys before, cached data will work

---

## 📊 API Limits

### JSearch (Free Plan)
- **Requests**: 2,500/month
- **Rate**: ~83/day
- **Cost**: $0

### Adzuna (Free Plan)
- **Requests**: 1,000/month
- **Rate**: ~33/day
- **Cost**: $0

### Combined Free Usage
- **Total**: 3,500 requests/month
- **Daily**: ~116 requests/day
- **Per User**: ~4 searches/day (30 users)

---

## ⚠️ Common Issues

### Issue 1: "Invalid API key"
**Fix**: Check for spaces or quotes in API key

### Issue 2: "Rate limit exceeded"
**Fix**: Wait 24 hours or upgrade plan

### Issue 3: No jobs showing
**Fix**: Check internet connection and API keys

---

## 📱 How to Verify It's Working

### Check Data Source
Look for indicator in app:
```
Source: JSearch ✅  → Working!
Source: Adzuna ✅   → Fallback working!
Source: Cache ⚠️   → Using offline data
```

### Check Console Logs
```
🔍 Searching JSearch for: Flutter Developer
✅ JSearch returned 20 jobs
```

---

## 🎉 You're Done!

Your app now has:
- ✅ Live job data from 2 APIs
- ✅ Automatic fallback system
- ✅ Offline cache support
- ✅ Location-based filtering
- ✅ AI-powered skill matching

**Next Steps:**
1. Test with different skills
2. Try changing location in settings
3. Monitor API usage in dashboards
4. Upgrade plans if needed

---

## 📚 More Information

- **Full Guide**: See `API_INTEGRATION_GUIDE.md`
- **API Service**: `lib/services/job_api_service.dart`
- **Configuration**: `lib/core/api_config.dart`
- **Controller**: `lib/controllers/recommend_controller.dart`
