# Books Homepage

Time to put your XML skills to the test! This one's a books discovery homepage with a welcome header, search bar, genre strip, and three horizontally scrolling book carousels.<br>
Right now, `activity_main.xml` is completely messed up on purpose. Fix the layout bugs to match the **Target UI** below, then check out the **Reference UI** for inspiration to improve it further for bonus points!

## Target UI

This is what the screen should look like right after fixing the initial bugs in `activity_main.xml`.

<div align="center">
  <img src="./TargetUI.jpeg" alt="Target UI (After Fixing Bugs)" width="260" /><br />
  <sub><b>Fixed Layout</b></sub>
</div>

## Reference UI (Bonus Inspiration)

This is a **reference UI**, not a strict requirement. Once you fix the broken layout, feel free to refine the design, spacing, colors, or add your own creative ideas.

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="./Reference UI.png" alt="Reference UI (Top)" width="260" /><br />
        <sub><b>Top View</b></sub>
      </td>
      <td align="center">
        <img src="./Reference UI 2.png" alt="Reference UI (Scrolled)" width="260" /><br />
        <sub><b>Scrolled View</b></sub>
      </td>
    </tr>
  </table>
</div>

All nine book covers (`book1.png` – `book9.png`) and `search_icon.xml` are already included in `app/src/main/res/drawable/`—you can also swap them out for your own favorite books if you want. Make sure you actually run the app on a phone or emulator to check your fixes, since Android Studio's Design Preview does not always show everything accurately.

### Things to Keep in Mind

- Focus on editing XML files inside `res/layout/`, `res/drawable/`, and `res/values/`. Leave `MainActivity.kt` as it is (unless you want to add interactivity for bonus points).
- Give proper `android:id` names to views like the search bar, genre buttons, and book items.
- Move hardcoded text and colors into `res/values/strings.xml` and `res/values/colors.xml`.

## What to Check in `activity_main.xml`

1. **Root & scrolling:** Check the root orientation, scroll view sizing, and top spacing.
2. **Header:** Look closely at the attributes on the welcome title.
3. **Search bar:** Check how the icon and text box are arranged, sized, and configured.
4. **Explore Genres:** Check the heading spacing/color, scroll direction, and whether all genre items are consistent.
5. **Book sections:** Compare heading styles, cover sizes, scaling, scrollbar direction, and how widths/weights behave inside `HorizontalScrollView`.
6. Also try to look for other possible bugs in UI/UX

## Bonus Ideas (Optional)

Once the bugs are fixed, you can try these to make your UI even better:

1. Try using **`ConstraintLayout`** to organize the screen layout cleanly.
2. Use **Material Design** components like `Chip`, `Button`, and rounded `MaterialCardView` instead of plain `TextView`s and bare images.
3. Add a **Hero Card** section using `LinearLayout` (like in the reference UI image).
4. Replace the `HorizontalScrollView` book rows with `RecyclerView` for smoother, reusable lists.
5. Add book titles, authors, ratings, or your own favorite books and colors!

## Setup and Submission

Check the root [README.md](../../README.md) for how to open this folder in Android Studio, bonus feature ideas, and the Pull Request steps.

All the best!<br>
We hope to see some crazy submissions!
