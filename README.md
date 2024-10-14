# Project 4 - *FAU Memory Game*

Submitted by: **Raul Chavez  Z-23688680**

**FAU Memory Game** is an app that is a memory game that uses emoji's related to FAU and Florida 

Time spent: **11** hours spent in total

## Required Features

The following **required** functionality is completed:

- [x] App loads to display a grid of cards initially placed face-down:
  - Upon launching the app, a grid of cards should be visible.
  - Cards are facedown to indicate the start of the game.
- [x] Users can tap cards to toggle their display between the back and the face: 
  - Tapping on a facedown card should flip it to reveal the front.
  - Tapping a second card that is not identical should flip both back down
- [x] When two matching cards are found, they both disappear from view:
  - Implement logic to check if two tapped cards match.
  - If they match, both cards should either disappear.
  - If they don't match, they should return to the facedown position.
- [x] User can reset the game and start a new game via a button:
  - Include a button that allows users to reset the game.
  - This button should shuffle the cards and reset any game-related state.
 
The following **optional** features are implemented:

- [x] User can select number of pairs to play with (at least 2 unique values like 2 and 4).
  * (Hint: user Picker)
- [x] App allows for user to scroll to see pairs out of view.
  * (Hint: Use a Scrollview)
- [x] Add any flavor you’d like to your UI with colored buttons or backgrounds, unique cards, etc. 
  * Enhance the visual appeal of the app with colored buttons, backgrounds, or unique card designs.
  * Consider using animations or transitions to make the user experience more engaging.

The following **additional** features are implemented:

- [x] Added a 'wins' and 'streak' counters that increment when you win, match all cards, and streak tha increments when you match
      cards in a row

## Video Walkthrough

Here's a walkthrough of implemented user stories:

![Project4Demo](https://github.com/user-attachments/assets/cfe54d69-6848-4600-a1f2-31a659211d13)



Before starting the app, you can see the app icon says Memory game, made up of cards with a casino background(hard to see background).

From top to bottom, when you app opens you two buttons, six cards, wins and streak, followed by my name and z number.
The two buttons are self explanatory doing what they say. The cards are in a three coloum grid, expanding vertically. 
The wins show how how many completed matches you have, an streak how many matches you made in a row. My name is present here, 
along with my z number. I tried matching the example that was given to us on CodePath, changing some of the colors to make it appear nicer.

When you click on 'Choose a size' a menu with three sizes appear, 3 pair, 6 pair, and 10 pair. Clicking on either will increase
the number of cards that appear, with 6 and 10 pair you have to scroll down to view all the cards.

When you click on 'Reset Game' the game resets your steak counter, and shuffling all the cards again with the same settings

After clicking on a card, the card will turl to reveal an emoji, or mark. Clicking another card will reveal that card's mark.
If the two cards are matching,the steak counter incrementsand the two cards will briefly stay on the screen before dissappearing. 
If the two cards do not match, the two cards stay on screen before fliping over the the backside, reverting your steak to zero.
When all cards dissapear, your wins counter increments.



## Notes

I created the cards following the unit 4 lab, and used the resources to create scroll view lazy Vgrid. I made 10 pair of cards
relating to FAU and Florida. An issue I ran into was when creating the 'choose a size'. If i choose 3 pairs, sometimes it would
cards that couldn't pair becuase I shuffled the cards before placing them, making the game immposible to finish. I solved it by 
forcing the game choose the top 6 (🦉,🐊,🌪️) ,12 (🌴,🐬,🎓), and 20 (☀️,🐢,🏖️,💰) cards when choosing a size, then the game would shuffle the cards.

Another issue I ran into was just the logic of how game played, and making sure the animations were working properly when cards
were selected. I mostly used trial and error to fix these issues. After I got the logic to work right, i created the wins, and 
streak counters

I wanted to add a casino background to the grid, but whenever I tried placing a background image, my cards would appear in wrong places so 
I gave up on that end and used a yellow background instead.

## License

    Copyright [yyyy] [name of copyright owner]

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
