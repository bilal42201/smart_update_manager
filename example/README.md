# Try the Smart Update Manager example

Use this demo to check what users see when your app changes its minimum
supported version. The thresholds come from the controls on the screen, so
you can try each case without a backend or a store release.

From the repository root, run the example on an Android or iOS device.

```sh
cd example
flutter pub get
flutter run
```

## Compare the three outcomes

These scenarios assume the installed example version is `1.0.0+1`, as set in
[pubspec.yaml](pubspec.yaml). The comparison ignores the build number.
On launch the example checks automatically. Choose **Later** to reach the
controls, then set both thresholds and tap **Simulate Update Check**.

| Minimum | Latest | Expected result |
| --- | --- | --- |
| 1.0.0 | 1.0.0 | A message confirms the app is up to date. |
| 1.0.0 | 1.2.0 | An optional update offers **Later**. |
| 1.5.0 | 2.0.0 | A required update has no **Later** button. |

Try the required update last. Restart the example to reset the controls.
The demo uses a placeholder `customUrl` in [lib/main.dart](lib/main.dart).
It takes precedence over the platform store IDs. Remove it and supply your
own IDs before testing store navigation.

Run `flutter test` from this directory to check the optional and required
dialogs with a simulated installed version.
