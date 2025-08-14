# AI App Development Prompt Template

**Generated for:** {{APP_NAME}}  
**Date:** {{TIMESTAMP}}  
**Platform:** {{PLATFORM}}  
**API:** {{API_NAME}}

---

## 📱 App Brief

### Core Functionality
{{CORE_FUNCTION}}

### App Category
{{CATEGORY}}

### Target Audience
- Primary: [Define your main user demographic]
- Secondary: [Define secondary users]
- Use cases: [List 3-5 main use cases]

---

## 🎯 Technical Requirements

### Platform Specifications
- **Target Platform:** {{PLATFORM}}
- **Framework:** React Native with Expo
- **Minimum OS Version:** iOS 13.0+ / Android 8.0+ (API level 26+)
- **Device Support:** iPhone 8+, iPad (9th gen)+, Android phones and tablets

### AI Integration
- **Primary AI Service:** {{API_NAME}}
- **API Documentation:** {{API_DOCS_URL}}
- **Required API Key:** {{API_KEY_NAME}}
- **Expected Usage:** [Estimate API calls per user per day]
- **Fallback Strategy:** [What happens when API is down]

### Performance Requirements
- **App Launch Time:** < 3 seconds
- **AI Response Time:** < 10 seconds for most operations
- **Offline Capability:** [Specify what works offline]
- **Data Usage:** Optimize for mobile data consumption

---

## 🎨 UI/UX Requirements

### Design Principles
- **Mobile-first design** with touch-friendly interfaces
- **Accessibility compliance** (WCAG 2.1 AA)
- **Dark/light mode support**
- **Responsive design** for various screen sizes

### Key Screens (Specify for each)
1. **Onboarding/Welcome Screen**
   - Purpose: [Brief description]
   - Key elements: [List main UI components]
   
2. **Main/Home Screen**
   - Purpose: [Brief description]
   - Key elements: [List main UI components]
   
3. **AI Processing Screen**
   - Purpose: [Brief description]
   - Key elements: [List main UI components]
   
4. **Results/Output Screen**
   - Purpose: [Brief description]
   - Key elements: [List main UI components]

### Visual References
- **Style Guide:** [Attach or describe visual style]
- **Color Palette:** [Primary, secondary, accent colors]
- **Typography:** [Font families and sizes]
- **UI Mockups:** [Attach screenshots or wireframes]

---

## ⚙️ Core Features Checklist

### Essential Features (Must-Have)
- [ ] **User Authentication** (if required)
  - Sign up/Login flow
  - Account management
  - Data privacy compliance

- [ ] **AI Integration**
  - API connection and error handling
  - Request/response processing
  - Rate limiting and quota management

- [ ] **Input Handling**
  - Image upload/camera capture
  - Text input with validation
  - File format support

- [ ] **Output Management**
  - Results display and formatting
  - Save/export functionality
  - Share to social media/messaging

- [ ] **Loading States**
  - Loading animations for AI processing
  - Progress indicators
  - Error state handling

### Nice-to-Have Features
- [ ] **History/Favorites**
  - Previous results storage
  - Bookmark favorite outputs
  - Search through history

- [ ] **Customization**
  - User preferences
  - Theme selection
  - Output format options

- [ ] **Social Features**
  - Share results
  - Community gallery
  - Rating/feedback system

### Advanced Features
- [ ] **Offline Mode**
  - Cache recent results
  - Offline-first architecture
  - Sync when connection restored

- [ ] **Analytics**
  - User behavior tracking
  - Performance monitoring
  - Crash reporting

- [ ] **Monetization** (if {{MONETIZATION}} != "Free")
  - In-app purchases
  - Subscription management
  - Ad integration

---

## 🔧 Technical Implementation

### State Management
- **Approach:** [Redux, Context API, Zustand, etc.]
- **Data Flow:** [Describe how data flows through the app]
- **Persistence:** [What data needs to be stored locally]

### API Integration
```javascript
// Example API call structure
const apiCall = async (input) => {
  try {
    const response = await fetch('{{API_ENDPOINT}}', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${{{API_KEY_NAME}}}`,
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        // API-specific parameters
      })
    });
    return await response.json();
  } catch (error) {
    // Error handling
  }
};
```

### Data Models
```javascript
// Define your main data structures
const UserModel = {
  id: String,
  email: String,
  preferences: Object,
  createdAt: Date
};

const ResultModel = {
  id: String,
  userId: String,
  input: Object,
  output: Object,
  createdAt: Date,
  metadata: Object
};
```

---

## 🧪 Testing Strategy

### Testing Checklist
- [ ] **Unit Tests**
  - API integration functions
  - Data processing logic
  - Utility functions

- [ ] **Integration Tests**
  - API connectivity
  - Database operations
  - External service integrations

- [ ] **UI Tests**
  - Screen navigation
  - Form submissions
  - Loading states

- [ ] **Device Testing**
  - iOS devices: [List specific models]
  - Android devices: [List specific models]
  - Tablet support (if applicable)

### Performance Testing
- [ ] App launch time
- [ ] Memory usage
- [ ] Network requests efficiency
- [ ] Battery consumption

---

## 📱 App Store Preparation

### App Store Assets
- [ ] **App Icon** (1024x1024px)
- [ ] **Screenshots** 
  - iPhone: 6.7", 6.5", 5.5" displays
  - iPad: 12.9" and 6th generation (if supporting)
- [ ] **App Preview Videos** (optional but recommended)

### App Store Metadata
- **App Name:** {{APP_NAME}}
- **Subtitle:** [Brief app description, max 30 characters]
- **Keywords:** [Relevant keywords for discoverability]
- **Description:** [Compelling app description]
- **What's New:** [For updates]
- **Category:** {{CATEGORY}}
- **Age Rating:** [Based on content]

### Legal Requirements
- [ ] **Privacy Policy** - Required for App Store
- [ ] **Terms of Service** - Recommended
- [ ] **Data Usage Disclosure** - Required for data collection
- [ ] **Third-party Licenses** - For any external libraries/APIs

### Pre-Launch Checklist
- [ ] Test on multiple devices and OS versions
- [ ] Verify all API keys and configurations
- [ ] Check app performance and stability
- [ ] Review App Store guidelines compliance
- [ ] Prepare customer support contact information

---

## 💰 Monetization Strategy ({{MONETIZATION}})

{{#if_monetization_not_free}}
### Revenue Model Details
- **Pricing Strategy:** [Specific pricing tiers]
- **Payment Processing:** [Stripe, Apple Pay, etc.]
- **Free Trial:** [Duration and limitations]
- **Premium Features:** [List exclusive features]

### Implementation Requirements
- [ ] Payment SDK integration
- [ ] Subscription management
- [ ] Receipt validation
- [ ] Restore purchases functionality
{{/if_monetization_not_free}}

---

## 📈 Success Metrics

### Key Performance Indicators (KPIs)
- **User Acquisition:** Downloads, install rate
- **User Engagement:** Daily/Monthly active users, session length
- **Feature Usage:** AI feature usage rate, success rate
- **Business Metrics:** Revenue (if applicable), conversion rate
- **Technical Metrics:** Crash rate, API response times

### Analytics Implementation
- **Tool:** [Google Analytics, Firebase, Mixpanel, etc.]
- **Events to Track:** [List key user actions]
- **Custom Dimensions:** [User properties to track]

---

## 🚀 Development Timeline

### Phase 1: MVP Development (2-4 weeks)
- [ ] Core AI integration
- [ ] Basic UI implementation
- [ ] Essential features only

### Phase 2: Polish & Testing (1-2 weeks)
- [ ] UI/UX refinements
- [ ] Performance optimization
- [ ] Bug fixes and testing

### Phase 3: App Store Preparation (1 week)
- [ ] Asset creation
- [ ] Compliance review
- [ ] App Store submission

### Phase 4: Launch & Iteration (Ongoing)
- [ ] Monitor user feedback
- [ ] Iterate based on usage data
- [ ] Plan feature updates

---

## 📋 Additional Notes

### Development Considerations
- [Any specific technical requirements or constraints]
- [Third-party integrations needed]
- [Compliance requirements (GDPR, CCPA, etc.)]

### Future Roadmap
- [Planned features for version 2.0]
- [Potential platform expansions]
- [Integration opportunities]

---

**Instructions for AI Agent:**
1. Use this template as your comprehensive guide
2. Implement features incrementally, starting with core functionality
3. Test thoroughly on real devices throughout development
4. Follow mobile app best practices for performance and user experience
5. Ensure all API integrations handle errors gracefully
6. Implement proper loading states and user feedback
7. Follow platform-specific design guidelines (iOS Human Interface Guidelines, Android Material Design)

**Attach to this prompt:**
- [ ] UI mockups or reference screenshots
- [ ] API documentation
- [ ] Brand guidelines or visual assets
- [ ] Any existing codebase or templates