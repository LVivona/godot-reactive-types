# Reactive Observer for Godot 4

A simple state management system for Godot 4. It separates your game data from your UI controls using signals, keeping your codebase clean and easy to maintain.

This implementation is based on **NoBSGodot's UI video**, but adds an optimized array system to prevent performance lag during big updates.

[<img src="https://img.youtube.com/vi/Yuw7CK5H8eA/hqdefault.jpg" width="600" height="300"
/>](https://www.youtube.com/watch?v=Yuw7CK5H8eA)


## The Core Feature: Staging Changes

Normally, if you change an array inside a loop (like adding 20 items), it fires a signal every single time. If your UI updates by wiping and rebuilding a list, your game will freeze up.

This system fixes that by letting you "stage" your changes to turn off signals, do your work, and then "commit" everything as a single update.


## Class Overview

* **`Observer`**: The base class. Handles clean memory management and passes signals up to parent observers.
* **`ObserverInt` / `ObserverFloat**`: Wrappers for numbers. Setting `.state` immediately fires a change signal.
* **`ObserverObject`**: Wrapper for standard Godot Objects. If you pass it another Observer, it will automatically link their signals together.
* **`ObserverArray`**: Wrapper for Arrays. Features standard functions like `append()`, `clear()`, and `pop_back()`, alongside `stage_changes()` and `commit_changes()` for safe bulk operations.