# SmartFare Implementation Questions & Clarifications

## 1. Target Market & Launch Strategy

### Which metro system(s) are we targeting for initial launch?
- **Option A**: Washington DC Metro (WMATA) - Has SmarTrip card system, GTFS feeds available
- **Option B**: NYC MTA - Larger market, OMNY payment system
- **Option C**: San Francisco BART - Tech-savvy population, Clipper card system
- **Option D**: Multiple smaller systems simultaneously

**Recommendation**: Start with DC Metro due to existing dynamic pricing interest and manageable scale.

### Launch Timeline
- When do you envision the MVP launch?
- Is there a specific transit agency partnership in progress?

## 2. Business Model Clarifications

### Revenue Streams
1. **How will the rewards/points system be funded?**
   - Transit agency partnership (they fund discounts for congestion reduction)
   - Advertising revenue within the app
   - Premium features subscription
   - Partner merchant fees for rewards redemption
   - Data insights sold to transit agencies

2. **What is the points-to-dollar conversion rate?**
   - Suggested: 100 points = $1.00
   - Need to model sustainability based on usage patterns

### Partnership Structure
- Will SmartFare handle actual payment processing or just calculate fares?
- How deep is the integration with existing payment systems (SmarTrip, OMNY, etc.)?
- Do we need read/write access to fare cards or just read?

## 3. Technical Integration Questions

### GTFS Data Access
1. **Static GTFS**: Most agencies provide this freely
2. **GTFS-RT**: Do we have confirmed access to real-time feeds?
3. **Additional APIs**: Will agencies provide:
   - Fare calculation APIs?
   - Payment integration APIs?
   - Ridership/crowding data?

### Payment Integration Depth
**Option 1: Observer Model**
- Users still pay with their existing cards
- We track trips and award points post-facto
- Simpler implementation, less regulatory burden

**Option 2: Payment Processor**
- We become a payment intermediary
- Direct fare collection and discount application
- Complex regulatory requirements

**Recommendation**: Start with Observer Model for MVP

## 4. Gamification Specifics

### Points System Design
1. **Base Points Structure**:
   - Peak hours: 10 points per trip
   - Off-peak: 20 points per trip
   - Weekend: 25 points per trip
   - Early bird (before 7 AM): 30 points per trip

2. **Bonus Multipliers**:
   - Consecutive day streaks
   - Referral bonuses
   - Special event bonuses
   - Green route bonuses (less crowded routes)

### Badge/Achievement Examples
- "Early Bird" - 10 trips before 7 AM
- "Weekend Warrior" - 20 weekend trips
- "Off-Peak Champion" - 50 off-peak trips
- "Green Commuter" - Choose less crowded routes 25 times
- "Loyalty Legend" - 365 days of transit use

### Rewards Catalog
1. **Direct Fare Discounts**: Primary reward
2. **Partner Rewards**: 
   - Local coffee shops
   - Retail partners near stations
   - Entertainment venues
3. **Exclusive Perks**:
   - Priority customer service
   - Beta feature access
   - Monthly transit passes

## 5. User Experience Clarifications

### Onboarding Flow
1. Should we require transit card linking during onboarding or allow "browse only" mode?
2. How much personal information do we collect upfront?
3. Do we need to verify student/senior status for special fares?

### Trip Tracking
1. **Automatic vs Manual**: Should trips be tracked automatically or require user action?
2. **Privacy Concerns**: How do we balance tracking with user privacy?
3. **Battery Usage**: Background location tracking impact?

## 6. Regulatory & Compliance

### Key Questions
1. Are there specific regulations about fare modification/discounting we need to consider?
2. Do we need special licenses to operate in each transit market?
3. What are the data sharing agreements with transit agencies?
4. ADA compliance requirements for the app?

### Data Privacy
1. User location data retention policy?
2. Opt-in vs opt-out for data collection?
3. Right to deletion implementation?

## 7. MVP Feature Prioritization

### Must-Have Features for Launch
Based on the PRD, confirming these are the absolute minimum:
1. Trip planning with fare display ✓
2. User accounts ✓
3. Basic points earning ✓
4. Simple rewards redemption ✓
5. Current fare status display ✓

### Quick Wins for Post-Launch
1. Push notifications for fare changes
2. Trip history and savings dashboard
3. Social sharing of achievements
4. Referral program

## 8. Analytics & Success Metrics

### What metrics are most important to track?
1. **User Engagement**:
   - Daily/Monthly active users
   - Average session duration
   - Trip completion rate

2. **Business Impact**:
   - Peak hour trip reduction percentage
   - User acquisition cost
   - Lifetime value per user

3. **System Performance**:
   - Fare calculation accuracy
   - Real-time data latency
   - App crash rate

## 9. Future Considerations

### Multi-Modal Transportation
1. When should we add bike-share, scooters, ride-share integration?
2. How do points work across different modes?
3. Unified payment across modes?

### B2B Features
1. Corporate transit benefits programs?
2. University/campus implementations?
3. Event-based transit incentives?

## 10. Development Approach

### Team Structure
- How many developers are available?
- Do we have transit domain expertise on the team?
- Who are the key stakeholders?

### Testing Strategy
1. Beta testing with transit agency employees?
2. Soft launch in specific stations/routes?
3. A/B testing for gamification features?

## Next Steps

1. **Immediate Priorities**:
   - Confirm target transit agency
   - Finalize points/rewards economics
   - Secure GTFS data access

2. **Technical Decisions**:
   - Choose between Firebase vs AWS backend
   - Decide on payment integration depth
   - Select analytics platform

3. **Legal/Compliance**:
   - Review transit agency requirements
   - Privacy policy development
   - Terms of service creation

Please review these questions and provide guidance on the areas most critical to your vision. This will help ensure the technical implementation aligns perfectly with your business goals.