# API Debugging Guide

## 🔍 Problem: "No internet connection" Error

### What I've Added

I've enhanced the code with **detailed logging** to help diagnose the issue. Now you'll see exactly what's happening in the console.

---

## 📊 How to Debug

### Step 1: Run the App with Console Open

**For Mobile/Desktop:**
```bash
flutter run
```

**For Web:**
```bash
flutter run -d chrome --web-renderer html
```

### Step 2: Check Console Logs

You'll now see detailed logs like this:

```
🚀 [Controller] fetchLiveJobs() called
📊 [Controller] User skills: [Flutter, Dart, Firebase]
📍 [Controller] Location preference: Pakistan
🌐 [Controller] Checking internet connectivity...
🌐 [Controller] Has internet: true
📡 [Controller] Fetching jobs from API...
🔍 [JobAPI] Searching for: Flutter Developer
📍 [JobAPI] Location: Pakistan
🔵 [JobAPI] Trying JSearch API...
🔵 [JSearch] Request URL: https://jsearch.p.rapidapi.com/search?query=Flutter+Developer+in+Pakistan&page=1&num_pages=1
🔵 [JSearch] API Key: YOUR_RAPID...
🔵 [JSearch] Response Status: 401
❌ [JSearch] 401 Unauthorized - Invalid API key
❌ [JSearch] Response: {"message":"Invalid API key"}
❌ [JobAPI] JSearch failed: Exception: JSearch API: Invalid API key (401)
🟢 [JobAPI] Trying Adzuna API...
🟢 [Adzuna] Request URL: https://api.adzuna.com/v1/api/jobs/pk/search/1?app_id=YOUR_APP_ID&app_key=YOUR_APP_KEY&results_per_page=20&what=Flutter+Developer
🟢 [Adzuna] App ID: YOUR_ADZUNA_APP_ID
🟢 [Adzuna] Response Status: 401
❌ [Adzuna] 401 Unauthorized - Invalid credentials
❌ [Adzuna] Response: {"error":"Invalid credentials"}
❌ [JobAPI] Adzuna failed: Exception: Adzuna API: Invalid credentials (401)
❌ [JobAPI] Both APIs failed, returning empty list
⚠️ [Controller] API returned 0 jobs, loading cache
💾 [Controller] Loading cached data...
⚠️ [Controller] No cached data found
🏁 [Controller] fetchLiveJobs() completed
```

---

## 🎯 Common Issues & Solutions

### Issue 1: 401 Unauthorized

**Console Shows:**
```
❌ [JSearch] 401 Unauthorized - Invalid API key
❌ [Adzuna] 401 Unauthorized - Invalid credentials
```

**Solution:**
1. Open `lib/core/api_config.dart`
2. Replace placeholder API keys with real ones:

```dart
// JSearch API
static const String jSearchApiKey = 'your-actual-rapidapi-key-here';

// Adzuna API
static const String adzunaAppId = 'your-actual-app-id-here';
static const String adzunaAppKey = 'your-actual-app-key-here';
```

3. Get keys from:
   - JSearch: https://rapidapi.com/letscrape-6bRBa3QguO5/api/jsearch
   - Adzuna: https://developer.adzuna.com/

---

### Issue 2: 403 Forbidden

**Console Shows:**
```
❌ [JSearch] 403 Forbidden - Access denied
```

**Solution:**
- Your API key doesn't have permission
- Check your subscription plan
- Verify API key is active

---

### Issue 3: 429 Rate Limit Exceeded

**Console Shows:**
```
❌ [JSearch] 429 Too Many Requests - Rate limit exceeded
```

**Solution:**
- You've exceeded your API quota
- Wait 24 hours for reset
- Upgrade to higher plan
- Use cached data temporarily

---

### Issue 4: Network/Timeout Error

**Console Shows:**
```
❌ [Controller] Error: SocketException: Failed host lookup
```
or
```
❌ [Controller] Error: TimeoutException after 15 seconds
```

**Solution:**
- Check your internet connection
- Try increasing timeout in `api_config.dart`:
```dart
static const int requestTimeoutSeconds = 30; // Increase from 15
```
- Check if API servers are down

---

### Issue 5: CORS Error (Web Only)

**Console Shows:**
```
Access to XMLHttpRequest at 'https://jsearch.p.rapidapi.com/search' 
from origin 'http://localhost:xxxx' has been blocked by CORS policy
```

**Solution:**

#### Option 1: Use Chrome with CORS Disabled (Development Only)
```bash
# Windows
chrome.exe --user-data-dir="C:/Chrome dev session" --disable-web-security

# Mac
open -n -a /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --args --user-data-dir="/tmp/chrome_dev_test" --disable-web-security

# Linux
google-chrome --user-data-dir="/tmp/chrome_dev_test" --disable-web-security
```

Then run:
```bash
flutter run -d chrome
```

#### Option 2: Use Proxy Server (Recommended for Production)

Create `lib/services/api_proxy.dart`:
```dart
class ApiProxy {
  static const String proxyUrl = 'https://your-proxy-server.com';
  
  static String getProxiedUrl(String originalUrl) {
    return '$proxyUrl?url=${Uri.encodeComponent(originalUrl)}';
  }
}
```

#### Option 3: Deploy Backend Proxy

Use a CORS proxy like:
- https://cors-anywhere.herokuapp.com/ (for testing)
- Deploy your own proxy server

---

### Issue 6: Invalid Response Format

**Console Shows:**
```
❌ [Controller] Error: FormatException: Unexpected character
```

**Solution:**
- API response format changed
- API is down or returning HTML error page
- Check API status page
- Verify API endpoint URLs

---

## 🧪 Testing Steps

### Test 1: Check API Keys

1. Open `lib/core/api_config.dart`
2. Verify keys are not placeholders:
```dart
// ❌ BAD
static const String jSearchApiKey = 'YOUR_RAPIDAPI_KEY_HERE';

// ✅ GOOD
static const String jSearchApiKey = 'abc123xyz789...';
```

### Test 2: Test Internet Connection

1. Open browser
2. Visit: https://jsearch.p.rapidapi.com
3. Should see RapidAPI page (not error)

### Test 3: Test API Directly

**JSearch Test:**
```bash
curl -X GET "https://jsearch.p.rapidapi.com/search?query=Flutter%20Developer&page=1&num_pages=1" \
  -H "x-rapidapi-key: YOUR_API_KEY" \
  -H "x-rapidapi-host: jsearch.p.rapidapi.com"
```

**Adzuna Test:**
```bash
curl "https://api.adzuna.com/v1/api/jobs/pk/search/1?app_id=YOUR_APP_ID&app_key=YOUR_APP_KEY&results_per_page=20&what=Flutter%20Developer"
```

### Test 4: Check Console Logs

Run app and look for:
- ✅ `Has internet: true`
- ✅ `Response Status: 200`
- ✅ `Parsed X jobs from response`

---

## 🔧 Quick Fixes

### Fix 1: Use Mock Data (Temporary)

If APIs aren't working, use mock data:

In `lib/controllers/recommend_controller.dart`, add:
```dart
Future<void> fetchLiveJobs() async {
  // ... existing code ...
  
  // TEMPORARY: Use mock data
  if (apiJobs.isEmpty) {
    apiJobs = _getMockJobs();
  }
  
  // ... rest of code ...
}

List<JobModel> _getMockJobs() {
  return [
    JobModel(
      title: 'Senior Flutter Developer',
      company: 'Google',
      requiredSkills: ['Flutter', 'Dart', 'Firebase'],
      salary: '\$120k',
      description: 'Build amazing mobile apps',
      location: 'Remote',
      sourceApi: 'Mock',
    ),
    // Add more mock jobs...
  ];
}
```

### Fix 2: Increase Timeout

In `lib/core/api_config.dart`:
```dart
static const int requestTimeoutSeconds = 30; // Increase from 15
```

### Fix 3: Change Location

In `lib/core/api_config.dart`:
```dart
static const String defaultLocation = 'United States'; // Try different location
static const String adzunaCountry = 'us';
```

---

## 📱 Platform-Specific Issues

### Mobile (Android/iOS)

**Issue:** Network permission denied

**Solution:**
- Android: Check `android/app/src/main/AndroidManifest.xml` has:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

- iOS: Check `ios/Runner/Info.plist` has:
```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>
```

### Web

**Issue:** CORS blocking requests

**Solution:** See "Issue 5: CORS Error" above

### Desktop

**Issue:** Firewall blocking requests

**Solution:**
- Check firewall settings
- Allow Flutter app through firewall
- Try disabling firewall temporarily

---

## 🎯 Expected Console Output (Success)

```
🚀 [Controller] fetchLiveJobs() called
📊 [Controller] User skills: [Flutter, Dart, Firebase]
📍 [Controller] Location preference: Pakistan
🌐 [Controller] Checking internet connectivity...
🌐 [Controller] Has internet: true
📡 [Controller] Fetching jobs from API...
🔍 [JobAPI] Searching for: Flutter Developer
📍 [JobAPI] Location: Pakistan
🔵 [JobAPI] Trying JSearch API...
🔵 [JSearch] Request URL: https://jsearch.p.rapidapi.com/search?query=Flutter+Developer+in+Pakistan&page=1&num_pages=1
🔵 [JSearch] API Key: abc123xyz7...
🔵 [JSearch] Response Status: 200
🔵 [JSearch] Parsed 20 jobs from response
✅ [JobAPI] JSearch returned 20 jobs
✅ [Controller] Received 20 jobs from API
🧠 [Controller] AI processed 20 jobs
📍 [Controller] Filtered to 15 jobs for Pakistan
💾 [Controller] Jobs cached successfully
🏁 [Controller] fetchLiveJobs() completed
```

---

## 🆘 Still Not Working?

### Checklist:

- [ ] API keys are correct (not placeholders)
- [ ] Internet connection is working
- [ ] Console shows detailed logs
- [ ] Checked for 401/403/429 errors
- [ ] Tried different location
- [ ] Increased timeout
- [ ] Tested API directly with curl
- [ ] Checked firewall/antivirus
- [ ] Tried on different network
- [ ] Cleared app cache and rebuilt

### Get Help:

1. Copy console logs
2. Check error message
3. Look for HTTP status codes (401, 403, 429, etc.)
4. Share logs for further debugging

---

## 📚 Files to Check

1. **API Configuration:**
   - `lib/core/api_config.dart` - API keys and settings

2. **API Service:**
   - `lib/services/job_api_service.dart` - API calls with logging

3. **Controller:**
   - `lib/controllers/recommend_controller.dart` - Job fetching logic

4. **Console:**
   - Run app and check console for detailed logs

---

## ✅ Summary

**What Changed:**
- ✅ Added detailed console logging
- ✅ Added HTTP status code detection
- ✅ Added specific error messages
- ✅ Added request/response logging
- ✅ Added CORS solutions for web

**How to Use:**
1. Run app with console open
2. Check logs for errors
3. Follow solutions for specific error codes
4. Add real API keys if needed

**Next Steps:**
1. Check console logs
2. Identify error type (401, 403, 429, etc.)
3. Follow solution for that error
4. Test again

---

**Status**: ✅ Enhanced Debugging Ready
**Console Logs**: ✅ Detailed
**Error Messages**: ✅ Specific
**CORS Solutions**: ✅ Provided
