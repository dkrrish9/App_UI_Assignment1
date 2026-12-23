# Nexora Homepage — Android UI Fix Challenge

Time to put your Android XML skills to the test! **Nexora** is a campus companion dashboard that brings a student's everyday campus information into one place. The starter Android project is intentionally broken: several views are placed in the wrong order, shifted with negative margins or translations, and spaced in ways that cause elements to overlap.

Your task is to repair the layout so the screen follows the **Target UI** below. Once the required layout is working, you can add your own thoughtful UI/UX improvements for bonus points.

This is an Android UI assignment. The required fixes should be possible mainly through XML resources; you do not need to build a backend or add application logic.

## Target UI

This is the intended layout after the required fixes. Match the overall section order, alignment, spacing, card arrangement, and scrolling behaviour. The image is a visual reference; small details such as icon choice and exact styling can be improved as part of your submission.

<div align="center">
  <img src="https://github.com/dkrrish9/App_UI_Assignment1/blob/3b47ce68c07a8646fc0e1ce8981ca177912a466f/android/nexora-homepage/target_ui.png" alt="Nexora campus dashboard target UI with coffee-brown welcome card and aligned sections" width="300" />
    <img src="https://github.com/dkrrish9/App_UI_Assignment1/blob/3b47ce68c07a8646fc0e1ce8981ca177912a466f/android/nexora-homepage/target_ui2.jpeg" alt="Nexora campus dashboard target UI with coffee-brown welcome card and aligned sections" width="300" />

  <br />
  <sub><b>Nexora Homepage — target layout reference</b></sub>
</div>

## What the screen should contain

1. **Greeting:** “Good morning!” appears first at the top of the page.
2. **Weather chip:** A compact “28°C · Pleasant day” chip sits below the greeting, aligned to the start of the content. In this target, it is below the greeting—not on the same horizontal row.
3. **Welcome card:** A prominent coffee-brown card contains the small “YOUR CAMPUS, CONNECTED” label, the headline “Everything you need, one campus away.”, and a supporting sentence about classes and campus updates. Keep that text in this order: label, headline, supporting copy.
4. **Quick actions:** Eight shortcuts are arranged in two evenly spaced rows of four: Timetable, Mess, Resources, Tasks, Attendance, Events, Lost & Found, and Settings.
5. **Latest announcements:** Announcement cards appear in a horizontal scrolling row. Cards should have consistent dimensions, readable content, and a visible gap; they must not overlap.
6. **Today's classes:** A heading sits directly above a timetable card. The row shows the time and room on the left, a divider, and the subject and faculty details on the right. A “VIEW FULL TIMETABLE” action appears below the class details.
7. **Footer:** “MADE FOR YOUR CAMPUS · NEXORA” appears after the timetable card with normal spacing. It must not overlap the card or disappear behind another view.

## How to work on this assignment

### 1. Fork the repository

1. Open [App_UI_Assignment1](https://github.com/dkrrish9/App_UI_Assignment1).
2. Click **Fork** and create a copy under your own GitHub account.
3. Do your work in your fork. Do not push directly to the original repository.

### 2. Clone your fork

Replace `YOUR_USERNAME` with your GitHub username:

```bash
git clone https://github.com/YOUR_USERNAME/App_UI_Assignment1.git
cd App_UI_Assignment1
```

Add the original repository as `upstream` so you can bring in future updates:

```bash
git remote add upstream https://github.com/dkrrish9/App_UI_Assignment1.git
git remote -v
```

### 3. Create a branch for your work

Create a descriptive branch instead of committing directly to `main`:

```bash
git switch -c fix/nexora-homepage-ui
```

### 4. Open the Android project

1. Open Android Studio.
2. Choose **File → Open**.
3. Select the `android/nexora-homepage` folder inside your cloned repository.
4. Allow Gradle sync to finish.
5. Run the starter app on an emulator or a physical Android device and inspect the broken screen before editing it.

### 5. Fix and test the UI

- Make the required fixes in `app/src/main/res/layout/activity_main.xml`.
- Use `app/src/main/res/values/` for colors and strings, and `app/src/main/res/drawable/` for reusable drawable resources or custom icons.
- Run the app after each group of changes. Check the full screen, including the bottom content and horizontal announcement scrolling.
- Build the project from the `android/nexora-homepage` directory:

```bash
./gradlew assembleDebug
```

### 6. Commit and push your branch

From the repository root:

```bash
git status
git add android/nexora-homepage/
git commit -m "Fix Nexora homepage Android UI"
git push -u origin fix/nexora-homepage-ui
```

If you use a different branch name, replace `fix/nexora-homepage-ui` in the push command with your branch name.

### 7. Open a Pull Request

1. Open your fork on GitHub. GitHub may show a **Compare & pull request** button for the branch you pushed.
2. Create a pull request with the original repository as the base: `dkrrish9/App_UI_Assignment1`, base branch `main`.
3. Select your fork and your feature branch as the compare/head branch.
4. Give the PR a clear title and explain the main fixes and any bonus improvements.
5. Add **before-and-after screenshots**. A short screen recording or GIF is welcome if you added interactions.
6. Submit the PR and respond to maintainer feedback if changes are requested.

**Submission rule:** Submit a Pull Request from your fork. Do not push directly to `dkrrish9/App_UI_Assignment1` and do not rename or move the `android/nexora-homepage` assignment folder.

## Things to keep in mind

- **Focus on the Android resources.** The required task is mainly about `app/src/main/res/layout/`, `app/src/main/res/drawable/`, and `app/src/main/res/values/`.
- **Leave `MainActivity.kt` unchanged** for the required UI fix. You may edit Kotlin only for a clearly described optional interaction or bonus feature.
- Keep the existing project structure and Gradle setup. Do not remove dependencies or change the application ID just to complete a layout task.
- Use meaningful `android:id` values for views that need to be referenced, tested, or made interactive.
- Move reusable text into `strings.xml` and reusable colors into `colors.xml`. Avoid scattering repeated hardcoded values throughout the layout.
- Use `dp` for dimensions and spacing, and `sp` for text sizes.
- Avoid negative margins and `translationX` / `translationY` positioning hacks. Use normal layout order, margins, padding, gravity, weights, or a suitable layout container.
- Keep the content aligned to a consistent horizontal margin. Use predictable and positive spacing between sections and quick-action rows.
- Make sure cards do not overlap, text is not clipped, and all content can be reached by scrolling.
- Keep the announcement cards side by side inside the `HorizontalScrollView`. A later card should have a positive start margin, not a negative one.
- Use readable text contrast and suitable touch target sizes. Add content descriptions to meaningful icons; decorative icons can be marked as decorative.
- Test on an emulator or phone. Android Studio's Design Preview is useful, but it is not a substitute for running the app.
- Do not commit generated or machine-specific files such as `local.properties`, `.gradle/`, `build/`, or personal IDE state.

## What kind of issues are in the starter, and how can you identify them?

The starter layout contains several intentional UI/UX issues. Some are immediately visible, while others become noticeable only when you scroll, resize the screen, or inspect how different views interact with each other.

Your job is not just to make the screen look correct. Understand **why the layout behaves the way it does** and fix the underlying problems rather than applying additional positioning hacks.

Use the Target UI as your reference and investigate the following areas.

| Area | Your debugging challenge |
|---|---|
| **Overall screen structure** | Compare the order of elements in the XML with the order in which they should appear on the screen. Are all sections positioned where they logically belong? |
| **Greeting & weather** | Inspect how these two elements are arranged. Compare their positions, alignment, and spacing with the target. |
| **Welcome card** | Something about the card's positioning and internal content hierarchy does not feel right. Investigate its dimensions, alignment, and the relationship between its child views. |
| **Quick actions heading** | Compare its alignment with the other section headings. Does it follow the same layout rules as the rest of the screen? |
| **Quick actions grid** | Look carefully at both rows. Are the items consistently spaced? Do the two rows follow the same alignment and sizing pattern? |
| **Announcements section** | Observe how the announcement cards interact with each other. What happens to their arrangement when you scroll horizontally? Check their dimensions and spacing. |
| **Today's classes** | Compare the heading and timetable card with the target. Also inspect how the time, room, divider, subject, and faculty details are arranged within the card. |
| **Footer** | Examine its position relative to the timetable and the remaining scrollable content. Does it behave like a natural part of the layout? |
| **Consistency & maintainability** | Look beyond what is immediately visible. Check IDs, reusable resources, text styling, dimensions, and other Android UI best practices. |

### A few debugging challenges

As you investigate, keep these questions in mind:

1. Does the order of views in a vertical layout affect their final screen positions?
2. What is the difference between changing a view's layout position and visually shifting it?
3. How do `layout_width`, `layout_height`, `layout_weight`, `gravity`, and `layout_gravity` influence a layout?
4. Why might a screen look acceptable in the Design Preview but behave differently when run on an actual device?
5. How can nested layouts and scrolling containers affect the positioning and visibility of their children?
6. What happens when multiple views have conflicting margins, dimensions, or positioning attributes?

### Your debugging approach

- Start by running the application and observing the complete screen before making changes.
- Compare the broken screen with the target reference section by section.
- Inspect the XML hierarchy and identify the attributes that could be responsible for the differences.
- Experiment with your findings instead of randomly changing values.
- Fix the layout systematically and verify that correcting one section does not break another.
- Start with the root `ScrollView` and its child. Check their width, height, orientation, padding, and `fillViewport` behaviour.
- Search `activity_main.xml` for `layout_marginTop` values that are negative and for `translationX` or `translationY` attributes. Remove the positioning hacks section by section rather than adding more offsets to counteract them.
- Test both vertical and horizontal scrolling, along with different screen sizes.
- Revisit the XML once everything looks correct. A visually correct layout should also be reasonably structured and maintainable.
- Fix the vertical order first: greeting → weather chip → welcome card → quick actions → announcements → today's classes → footer.
- Fix one section at a time, from top to bottom. Run the app after each section so you can see which change solved the problem.

## Bonus ideas — make the fixed UI even better

Complete the required layout fixes first. Then choose improvements that add real value and describe them in your Pull Request.

1. **Polish the visual system:** refine the coffee-brown, cream, terracotta, ochre, and muted-sage palette. Create reusable styles for headings, labels, cards, and spacing.
2. **Upgrade the icons:** replace generic system icons with consistent Material or custom vector assets. Add ripple/pressed states and accessible labels to interactive shortcuts.
3. **Make quick actions interactive:** open a simple screen, dialog, or detail panel when a shortcut is tapped. A static demo is fine; no backend is required.
4. **Add search:** create a search experience for timetable entries, announcements, resources, or campus services.
5. **Improve announcements:** add category chips, publication dates, an unread indicator, or a “Read more” affordance while keeping horizontal scrolling smooth.
6. **Expand the timetable:** show more than one class, highlight the next class, or add a weekly timetable view.
7. **Add bottom navigation:** for example, Home, Campus, Calendar, and Profile. Ensure it does not cover the scrollable content.
8. **Improve responsiveness:** check smaller phones, landscape mode, and larger font sizes. Avoid fixed widths where they cause clipping.
9. **Improve accessibility:** add content descriptions, adequate contrast, clear focus states, and sufficiently large touch targets.
10. **Try a different layout structure:** use `ConstraintLayout` to reduce unnecessary nesting, or `RecyclerView` if you turn announcements into a dynamic list. This is optional; a well-built `LinearLayout` solution is completely acceptable.
11. **Add a theme option:** create a dark theme that keeps the Nexora identity and preserves readable contrast.

You are not limited to this list. Original ideas are welcome, provided the required screen remains complete and usable.

Have fun fixing Nexora — and make the campus experience feel like a real product!
