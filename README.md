# OOP-year-3
Member A – Core Gameplay &amp; Logic  (Handles card system, deck, game loop)  
Member B – UI/UX &amp; Animations  (Handles screens, transitions, animations,
polishing)

Member C – Data, State Management, Saving System  (Game data, JSON, progression,
shops)


Week 1 – Setup & Foundations
ALL MEMBERS
Set up Flutter project
Decide art style (simple shapes / placeholder images)
Choose state management (Provider / Riverpod / Bloc)
Make GitHub repo

Member A (Gameplay)
Create Card class (rank, suit, value, ability)
Create Deck class (shuffle, draw, discard)
Create Hand system (max 8 cards)
Write basic poker hand evaluator (pair, two pair, straight, etc.)

Member B (UI/Animations)

Build main menu UI
    Play
    Settings
    Quit
Create basic table screen layout
Card placeholders
Buttons: Draw, Discard, Play Hand
Start designing reusable card widget

Member C (Data/State)
Create data models in JSON:
    Cards
    Jokers
    Blinds (Small Blind / Big Blind / Boss)
Decide state management
Implement a simple GameState class

Week 2 – Core Gameplay
Member A
Implement scoring system
Implement “Play Hand → Add score → Reduce Blind”
Implement discard & draw logic
Add Joker effects (start with 3 simple ones)

Member B
Add animations:
    Card slide in/out
    Card flip
    Score counter animation
Improve UI layout & responsiveness
Add background, glow effect for good hands

Member C
Build Shop screen (reroll, buy cards)
Build Pack opening UI logic (choose 1 of 3)
Add local save file system (shared_preferences)
Create example JSON for:
    10 cards
    5 jokers
    3 blinds

Week 3 – Game Progression
Member A
Add more Joker abilities
Add more poker hands (Full House, Straight Flush)
Add blind difficulty scaling

Member B
Add transitions between screens:
    Menu → Table
    Table → Shop
    Shop → Next Round
Add effects:
    Score popup
    Shake screen on high score
    Start polishing card visuals

Member C
Implement full run system:
    Small Blind → Big Blind → Boss
    After Boss → New Ante
Add JSON config for multiple Antes
Add saving & loading full game progress

Week 4 – Polishing & Testing
Member A
Bug fixing gameplay logic
Balance card values
Test full runs

Member B
Polish UI everywhere
Add sound effects
Add simple particle effects

Member C (optional if done before dateline)
Optimize state management
Add settings:
    Volume
    Speed
    Vibration
Build release APK 
