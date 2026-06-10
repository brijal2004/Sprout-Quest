# Task 1: Design a 5-Minute Engagement Loop
**Project Name:** SproutQuest: Sprout's Garden Adventure  
**Target Audience:** Ages 3–5 Years  

---

## 1. What the Activity Is
**"Sprout's Garden Adventure"** is an interactive, color-matching and nurturing activity. The child is introduced to "Sprout the Seedling"—a cute, bouncy, animated character who needs help watering and growing colorful flowers in a magical garden. 

The core task is to look at a colored flower and match it with a corresponding colored watering can or watering cloud (e.g., drag a blue cloud to a blue flower, or tap a yellow cloud to water a yellow flower).

---

## 2. Why a 3-to-5-Year-Old Would Enjoy It

* **Nurturing Loop:** Children in this developmental stage love seeing their actions have an immediate, visible impact. Watering a tiny bud and watching it instantly sprout into a blooming flower satisfies their curiosity and sense of agency.
* **Vibrant Visuals & High Contrast:** 3-to-5-year-olds respond strongly to bright, high-contrast primary and secondary colors, clear facial expressions on characters, and friendly environment designs.
* **Friendly Companion (Mascot):** Sprout smiles, giggles, bounces, and claps when the child is successful, creating a strong emotional connection.
* **Multi-Sensory Feedback:** Every tap and action is reinforced by whimsical sound effects (bubbling water, happy chiming, magical sparkles) and bouncy animations, ensuring high engagement without frustrating complex mechanics.

---

## 3. How the Child Interacts with It

To keep frustrations to a minimum (as motor skills are still developing), the game supports two simple interaction styles:
1. **Simple Tap:** The child taps a matching colored cloud to rain down water on the flower below.
2. **Drag-and-Drop (Optional/Auto-assist):** The child drags a watering can to a flower of the same color. If the child drags it close enough, it magnetically snaps into place, tilting to water the flower automatically.

### UI Features for Toddlers:
* **No text constraints:** All instructions are spoken by a warm, child-friendly voiceover.
* **Jumbo touch targets:** Buttons and items are oversized to prevent mis-taps.
* **Zero negative feedback:** If a child matches colors incorrectly, the cloud gently shakes its head and floats back. No buzzer sounds or "wrong" signs.

---

## 4. What Reward the Child Gets

* **Immediate Micro-Rewards:**
  * **The Growth Burst:** When watered, the flower bud wiggles, grows, and blooms with a shower of sparkly particle animations.
  * **Happy Mascot Reaction:** Sprout jumps in the air, claps, and says, *"Yippee! You did it!"*
  * **Star Collect:** A shiny star flies from the flower to the star meter at the top of the screen with a satisfying "ding" sound.
* **Milestone Rewards:**
  * After watering 3 flowers, a cute ladybug or butterfly flies in and lands on one of the flowers, waving at the child.
  * After watering 5 flowers, the child receives a "Super Gardener" badge that spins on screen.

---

## 5. What Happens When the 5 Minutes Are Over (The Clean Exit)

To prevent screen-time meltdowns and support parents, the game uses a gentle, narrative-driven offboarding flow:

1. **The Transition (4:30 Mark):** The sun begins to set in the garden background. The colors shift to a warm, cozy orange and purple hue. The background lullaby music becomes slower and softer.
2. **The Announcement (4:45 Mark):** Sprout the Seedling lets out a big, cute yawn. A friendly voiceover says, *"The sun is setting, and the garden is ready to rest! Sprout is getting sleepy."*
3. **The Lock/Offboarding Screen (5:00 Mark):** Sprout rolls into a cozy bed of leaves, closes eyes, and falls asleep, snoring gently (with a visual "Zzz").
4. **Friendly Character Screen:**
   ```
   +-------------------------------------------------+
   |  [⭐ 12 Stars]                      [⚙️ Parent] |
   |                                                 |
   |           Sprout is sleeping...                 |
   |                  (Zzz)                          |
   |                 |\_/|                           |
   |                 (o.o)  *snore*                  |
   |                ( > < )                          |
   |               =========                         |
   |                                                 |
   |      "Great job! You grew 5 flowers today!"     |
   |      Let's give Sprout a break. See you tomorrow!|
   +-------------------------------------------------+
   ```
5. **Parental Controls:** The screen lock requires a simple mathematical parental gate (e.g., swipe up with two fingers or solve "3 + 5 = ?") to unlock or extend play, encouraging the child to put the device down and transition to real-world activities.

---

## 6. Rough Wireframe Sketch

```
+-------------------------------------------------------------+
| [⭐ Star Counter: 8 ]                     [⚙️ Parents Gate] |
+-------------------------------------------------------------+
|                                                             |
|          _.._                                               |
|        .'    '.     <-- Smiling Water Cloud (Blue)          |
|       (________)                                            |
|        | | | | (gentle rain drops)                          |
|                                                             |
|    _                                    /~\                 |
|  /   \    <-- Sprout the Seedling      C o o               |
| | o o |       (Claps & Smiles)          \_/                 |
|  \_-_/                                   |                  |
|   /|\                                   / \  <-- Blue Bud   |
|  / | \                                 =====   (Blooming!)  |
|                                                             |
+-------------------------------------------------------------+
| [ Yellow Cloud ]    [ Blue Cloud ]       [ Red Cloud ]      |
+-------------------------------------------------------------+
```
