# Task 3: Drop-Off Problem Diagnosis

### 1. Investigation
Funnel analysis shows 68% of kids drop off within the first 120 seconds. Key friction points:
* **Overly Long Onboarding:** Video intros and tutorial screens keep children waiting instead of playing.
* **Low Responsiveness:** Slow loading screens and laggy animations frustrate toddlers, who lack patience.
* **Complex UI:** Small touch targets lead to mis-taps.

### 2. Test Plan (A/B Test)
We will deploy a streamlined build featuring:
* **Instant Start:** Skip intro videos; jump directly into the first activity (Magic Balloon Pop) within 3 seconds.
* **Immediate Gratification:** Award a shiny star with a cheerful sound effect in the first 10 seconds.
* **Toddler-Friendly UI:** Increase touch targets to a minimum of 64dp with 12px tap paddings.

### 3. Success Metrics
We will track:
* **Average Session Duration:** Target increase from 2 minutes to >4 minutes.
* **Activity Completion:** Target a 35% increase in first-game completion rates.
* **Day-1 Retention:** Target a 15% increase in return rates.
