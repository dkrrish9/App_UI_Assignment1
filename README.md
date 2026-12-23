# Axios App Wing: UI Assignment

Welcome to the first App Wing assignment. The idea is simple: **fix the broken UI, then make it your own.**

Each starter project in this repo ships with an intentionally broken layout. Your job is to spot and fix the bugs so the screen matches the target UI and then push it further with your own theme, polish and ideas for bonus points.

## Repository Structure

```text
App_UI_Assignment1/
├── .github/
│   └── PULL_REQUEST_TEMPLATE.md
├── android/
│   ├── books-homepage/      (Android starter project 1)
│   ├── character-profile/   (Android starter project 2)
│   └── nexora-homepage/     (Android starter project 3)
├── ios/                     (iOS starter project)
├── .gitignore
└── README.md
```

## Choosing a Project

- You need to do **1 project** from whichever platform you want (Android or iOS). If you want, you can also submit for both Android and iOS.
- For **Android**, you can choose any 1 from the 3 starter projects inside `android/`.
- For **iOS**, work on the starter project inside `ios/`.

> Once you pick a project, read the `README.md` inside that specific project folder for the Target UI, Reference UI, hints and project-specific instructions.
>
> **README.md links:**
> - Android: [character-profile](./android/character-profile/README.md) | [books-homepage](./android/books-homepage/README.md) | [nexora-homepage](./android/nexora-homepage/README.md)
> - iOS: [ios](./ios/README.md)

## Rules for iOS Projects

- Refer to the [iOS README.md](./ios/README.md) inside the `ios/` folder for all setup instructions and project rules.

## Rules for Android Projects

- This is a **pure XML** assignment. No Kotlin logic is required, so leave `MainActivity.kt` untouched (unless you want to add interactivity for extra points!).
- Edit XML files inside `res/layout/`, `res/drawable/` and `res/values/`.
- Stick to basic views (`LinearLayout`, `ScrollView`, `HorizontalScrollView`, `CardView`, `TextView`, `EditText`, `Button`, `ImageView`). If you want to explore further like using `ConstraintLayout` for bonus points, feel free to use it, though it is not mandatory.
- Always test your fixes by actually running the app on a phone or emulator, because Android Studio's Design Preview does not always show runtime issues accurately.

## How to Open an Android Project in Android Studio

Follow these steps:

1. Open Android Studio.
2. Click **Open** (or **File -> Open**).
3. Navigate inside your cloned `App_UI_Assignment1` folder and into `android/`.
4. Select **only your chosen project folder** (for example, `android/character-profile` or `android/books-homepage`), then click **Open** (do not open the root `App_UI_Assignment1` folder or the `android/` folder itself, otherwise the project will not work properly).
5. Wait for Gradle Sync to finish.
6. Run the app on your phone or an emulator to check how it actually looks.

Because this repo has multiple projects inside subfolders, **do not open the top-level `App_UI_Assignment1` folder or the `android/` folder** in Android Studio. If you do, Gradle sync will fail and the Run button will not work properly.

## Assignment Breakdown

### Part 1: Fix the Broken UI 

- Fix the UI/UX issues you are able to spot in your chosen project.
- Add clean, descriptive `android:id` names to interactive views (like buttons, inputs, and important images).
- Move hardcoded text and hex colors into `res/values/strings.xml` and `res/values/colors.xml`.

### Part 2: Make It Your Own 

Once the base layout is fixed, upgrade it however you like. You can re-theme the entire screen, add custom icons or drawables, experiment with extra XML widgets or follow the **Reference UI** in your project folder's README.md for inspiration. Coming up with your own original ideas and creativity will earn you more points than just copying the listed examples.

## How to Submit (Android Only)

> **iOS students:** Follow the submission steps in the [iOS README.md](./ios/README.md) instead.

The `main` branch stays locked as the starter code, so you will submit your work through a **Fork and Pull Request**.

1. First fork this repo by clicking on the **Fork** button at the top right of this GitHub page to create your own copy.

2. Now clone your fork locally by running the following command in your terminal (PowerShell on Windows, or Terminal on Mac/Linux).
   ```bash
   git clone https://github.com/<your-github-username>/App_UI_Assignment1.git
   cd App_UI_Assignment1
   ```

3. Now create a new branch by running:
   ```bash
   git checkout -b <your-name>-<enrollment>-<project-name>
   ```
   Example: `git checkout -b rohan-lci2026046-character-profile`

4. Make your edits and test on a phone or emulator:
   Open only your chosen project subfolder in Android Studio (refer to the steps given above), fix the UI, add your upgrades and take clear screenshots of the running app on your device/emulator (include both top and scrolled views if the screen scrolls).

5. Commit and push your changes by running these commands one by one:
   ```bash
   git add .
   git commit -m "Fix UI bugs and customize <project-name>"
   git push origin <your-name>-<enrollment>-<project-name>
   ```

6. **Open a Pull Request**
   - Go to your fork (`https://github.com/<your-github-username>/App_UI_Assignment1`) and click **Compare & pull request**.
   - If you do not see that button, go to the **Pull requests** tab -> **New pull request** -> **compare across forks** and select your fork and new branch.
   - Make sure the PR targets `dkrrish9/App_UI_Assignment1` (`main`) from your new branch.
   - Attach your app screenshots and fill in the PR description **yourself**.

> **Note:** Your Pull Request will be reviewed and graded through comments and labels. **PRs will not be merged into `main`**, so do not worry if yours stays open after review.

All the best and have fun building!
