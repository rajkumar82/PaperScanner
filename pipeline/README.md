# PaperScanner pipeline (local Jenkins)

Job **paperscanner** in the local Jenkins (http://127.0.0.1:8080). Nothing triggers it by itself: open the job and press **Build Now**.
It builds the Android APKs and publishes nothing. It builds `main` as it is on GitHub, so commit and push first.

| Stage | What it does | If it fails |
|---|---|---|
| Checkout | empties the workspace and checks out `main` | check that `git ls-remote` works for this repo without a prompt |
| Install | `flutter pub get` |  |
| Analyze | `flutter analyze` | nothing is built |
| Test | `flutter test` | nothing is built |
| Build | release APKs `paperscanner.apk` (64-bit) and `paperscanner-armv7.apk`, kept on the build page | no APK |

Needs, on this PC: Flutter, the Android SDK, Java and Git on the PATH, and Jenkins running as the Windows user who is signed in to gcloud and GitHub.

Setting up: the job and the Jenkins sign-in task are made by the scripts in `SchoolLearning/pipeline/` (outside this repo).
By hand instead: New Item > Pipeline > "Pipeline script from SCM" > Git, this repo's URL, branch `*/main`, script path `pipeline/Jenkinsfile`.

The job does not publish a GitHub Release; do that by hand (see the main README). The APKs are signed with this
PC user's debug keystore, the same as a build from a terminal.
