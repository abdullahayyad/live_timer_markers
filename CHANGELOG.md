## 0.2.0

* `TimerMarker.countDown(overtime: true)` keeps counting past zero and shows
  how late the timer is as a negative duration (`-01:23`).
* `LiveTimerMarkersController.onFinished` is called once for each countdown
  whose time is up.
* `TimerMarker.isFinishedAt` tells whether a countdown's time is up.
* `formatTimerLabel` shows negative durations with a minus sign instead of
  `00:00`.
* The example uses `package:material_ui` and needs Flutter 3.47. The package
  itself still supports Flutter 3.22.

## 0.1.0

* First release.
* `LiveTimerMarkersController` keeps timer markers ticking and exposes them
  as a `Set<Marker>`.
* `TimerMarker.countUp` and `TimerMarker.countDown`, with per-marker styles,
  `styleBuilder` and custom label formatters.
* `TimerMarkerStyle` for colors, font, padding, shape, outline, pointer and
  shadow.
* Icon caching: each label is drawn once and shared between markers.
