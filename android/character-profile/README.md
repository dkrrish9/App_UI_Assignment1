# Character Profile

Time to put your XML skills to the test! This one's a game character profile screen with a hero card, bio, special skills, an equipment list and bottom action buttons.<br>
Right now, `activity_main.xml` is completely messed up on purpose. Fix the layout bugs to match the **Target UI** below **as closely as you can**, then go all out and make it your own for bonus points.

## Target UI

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="./reference_top.jpg" alt="Target UI (Top)" width="260" /><br />
        <sub><b>Top View</b></sub>
      </td>
      <td align="center">
        <img src="./reference_bottom.jpg" alt="Target UI (Scrolled)" width="260" /><br />
        <sub><b>Scrolled View</b></sub>
      </td>
    </tr>
  </table>
</div>

Use any character image you like for the profile picture by adding it to `app/src/main/res/drawable/` and updating the `ImageView`. Also make sure you actually run the app on a phone or emulator to check your fixes, since Android Studio's Design Preview does not always show everything accurately.

## Things to Keep in Mind

- Only edit XML files inside `res/layout/`, `res/drawable/`, and `res/values/`. Leave `MainActivity.kt` as it is.
- The starter uses `LinearLayout`, `ScrollView` and `CardView`. If you want to explore `ConstraintLayout`, feel free to use it for the extra bonus points though it's not mandatory to include it.
- Give proper `android:id` values to all the interactive views like buttons, following the general Android naming convention (descriptive camelCase or snake_case names like `btnShare` or `btn_share`).
- Move hardcoded text and hex colors into `res/values/strings.xml` and `res/values/colors.xml` (also try to learn why we do this and what is the benefit of this).
- Don't forget to add `android:contentDescription` to your images for accessibility.
- Check the entire screen from top to bottom for spacing, alignment, sizing, missing items, icon placement and scrolling while you fix the UI.

## What to Check in `activity_main.xml`

1. **Root & scrolling:** Check the screen spacing on a real device and how scrolling behaves with the bottom bar.
2. **Header & profile card:** Look closely at the title attributes, avatar and how the character details are arranged.
3. **Section order:** Compare the overall flow of sections against the Target UI.
4. **Special skills:** Compare the 4 skill cards carefully for layout, sizing, alignment and readability.
5. **Equipment & bottom bar:** Check the equipment list and bottom action buttons closely against the Target UI.
6. Also keep an eye out for non-visual best practices (IDs, strings, colors) and any other UI/UX issues.

## Bonus Ideas

Here are a few things you can try in increasing order of difficulty. Doing something apart from this list using your own creativity will earn you even more points!

1. Upgrade the **Profile card** by rounding the avatar, adding an XP bar (`ProgressBar`), or adding a small stats row.
2. Replace the default icons with custom ones in `res/drawable/` (you can grab free icons from [Google Fonts Icons](https://fonts.google.com/icons) or Android Studio's Vector Asset tool) and try adding icons to buttons.
3. Experiment with custom rounded `<shape>` drawables in `res/drawable/` for badges, icon backgrounds, or stat pills.
4. Try organizing parts of the screen with `ConstraintLayout` instead of nested `LinearLayout`s, or add a `HorizontalScrollView` if it fits your design.
5. Re-theme the whole screen into your own character (an anime hero, game character, cricketer or even your own profile).

## Reference UI

Here is one example of how the same screen can look after adding some polish and bonus features. This is not a strict target, coming up with your own theme and ideas will earn you even more points.

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="./enhanced_top.jpg" alt="Reference UI (Top)" width="260" /><br />
        <sub><b>Top View</b></sub>
      </td>
      <td align="center">
        <img src="./enhanced_bottom.jpg" alt="Reference UI (Scrolled)" width="260" /><br />
        <sub><b>Scrolled View</b></sub>
      </td>
    </tr>
  </table>
</div>

## Setup and Submission

Check the root [README.md](../../README.md) for how to open this folder in Android Studio, bonus feature ideas and the Pull Request steps.

All the best!<br>
We hope to see some crazy submissions!
