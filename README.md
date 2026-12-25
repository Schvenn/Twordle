## TWORDLE ©
Twordle on Github is a WORDLE™ inspired clone created by Schvenn and is licensed under the MIT License.

This version was created with the intent of allowing people to play multiple rounds per day, and learn strategies.

[Original Wordle](https://www.nytimes.com/games/wordle/index.html) | [Original Creator](https://www.nytimes.com/2022/01/03/technology/wordle-word-game-creator.html) | [Ownership](https://www.nytco.com/press/the-new-york-times-acquires-wordle/)

Twordle is an independently developed word game and is not affiliated with or endorsed by The New York Times Company.

Twordle though, is very, very different, because it:

- Allows infinite plays, rather than one game per day.
- Adds custom sounds, which can be enabled or disabled.
- Provides help and scoring explanations.
- Adds a "Pro" level with much greater difficulty.
- Adds a rewarding scoring feature.
- Adds a speed and round bonus for fast and efficient solves.
- Has hidden Easter eggs for studious players.
- Adds a "learn a word" feature for teaching the player a new word every game.
- Provides player statistics and a player profile.
- Separates statistics by dictionary used.
- Allows saving of a default first word.
- Uses a much larger dictionary.
- Allows dictionary browsing.
- Allows selection between 4 different dictionary levels.
- Allows the user to add words to a custom dictionary.
- Incorporates a full dictionary with definitions and example usage for every word.
- Allows the user to customize definitions and examples.
- Provides an interactive keyboard.
- Adds keyboard macros and navigation for speed play.
- Adds a concede feature.
- Adds a lookup feature to validate a play before making a guess.
- Adds a hint feature to reveal letters in case the player gets stuck.
- Adds an evaluate feature to estimate the number of possible matches remaining based upon a guess, either real-time or for specific words.
- Adds a cheat feature to show all matching words from the current dictionary, based on known letters.
- Adds an undo feature.
- Provides confirmation dialogue before performing activities that cost points or erase data, including: clearing stats or profile, using concede, cheat, hint and undo.
- Provides statistics regarding top winning words and words that have never helped the player win.
- Provides a definition and example for every word, as it's played.
- Allows the user to lookup definitions on external resource [The Free Dictionary](thefreedictionary.com)
- Allows the user to send a text based version of their result to social media platforms.
- Allows the user to send an image based version of their result to social media platforms.
- Allows the user to save an image of their result for future posterity or for sharing on social media platforms.
- Is designed to work on both desktop and mobile based platforms.
- Can be installed as a PWA (Progressive Web App), making it indistinguishable from other apps.
- Is available via SSL (HTTPS) for added security.
- Does not advertise to you or track you.
- Is hosted on GitHub for full code transparency.
- Is provided under the MIT permissive license.

<img width="1461" height="1290" alt="image" src="https://github.com/user-attachments/assets/9cb4c58a-eb39-4766-802b-06c518a73c7c" />


---
# TwordleWeb

Also included is a TworldeWeb PowerShell module for playing the game locally, starting and stopping the web server and several tools for updating the dictionary:

```
Usage: TwordleWeb (start | stop | -help | -remove "word" | -type "word" "type" | -level "word" # | -update "file.json")

start                   to start a local instance of Twordle using a Python web server.
stop                    to stop the local instance of Twordle.
-help                   to see this screen.
-remove "word"          to remove a word from Definitions.json.
-type "word" "type"     to update the type of a word (noun, verb, adjective, interjection, adverb, plural, preposition, pronoun, participle, conjunction).
-level "word" #         to update the commonality of a word, with 1 being the easiest, 3 being the most obscure.
-update "file.json"     to import changes from a file, adding new words and updating existing.
```
