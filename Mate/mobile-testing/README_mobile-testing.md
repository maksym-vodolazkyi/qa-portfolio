# Mobile Testing (Android)

This folder contains mobile QA bug reports from Jira (`echo-oct26`, `EO Sprint 2`) across three Android applications.

## Folder Structure

* **`mobile-testing-bug-reports.xlsx`** — structured bug reports grouped by application with Jira links, steps, expected/actual results, environment details, priority, and status.

## Tested Applications & Scope

* **IMDb** (`Redmi Note 14 Pro+ 5G`, Android 16) — profile fields (`Bio`, `Username`) and `Add User Review` form behavior under large text input and screen rotation (`EO-104`, `EO-105`, `EO-107`).
* **Evernote** (`Redmi Note 14 Pro+ 5G`, Android 16) — note duplication and large text handling in notes/editor (`EO-108`, `EO-109`).
* **ToDo (`com.mate.todo`)** (`Android Emulator - Medium Phone API 37.0`, Android 17) — long task text display, scrolling/editing tasks in the list, and `Select / unselect all` action in an empty `Trash` (`EO-136`, `EO-138`, `EO-139`).

## Key Findings Summary

* **Total bugs logged:** 8 (`7` with status `Done`, `1` with status `Rejected`).
* **Highest / High:** `EO-139` (`Highest`) — app crash when tapping `Select / unselect all` in an empty `Trash`; `EO-136` and `EO-138` (`High`) — long task text cut off/overlapping and issues with scrolling or editing tasks in the ToDo list.
* **Medium:** `EO-107` — review text fields cleared on screen rotation; `EO-108` — error when duplicating a long note; `EO-109` — editor content disappearance/UI overlap after pasting large text.
* **Low:** `EO-104` — ANR/freeze after pasting large text into `Bio`; `EO-105` — `Rejected` (input stop on `Username` after reaching length limit).
