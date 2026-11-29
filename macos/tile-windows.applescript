-- tile-windows.applescript
-- Tile three apps on the current screen:
--   left column, top 2/3     -> leftTopApp
--   left column, bottom 1/3  -> leftBottomApp
--   right half               -> rightApp
-- Apps must be running with a window open; the front window of each is moved.
-- Requires Accessibility permission for whatever runs it (Script Editor,
-- Shortcuts, Terminal/iTerm2 for osascript).
-- Process names: osascript -e 'tell application "System Events" to get name of every process whose background only is false'

use AppleScript version "2.4"
use framework "AppKit"
use scripting additions

property leftTopApp : "Hermes"
property leftBottomApp : "iTerm2"
property rightApp : "Safari"
property topFraction : 2 / 3

on run
	set {vx, topY, vw, vh} to screenArea()
	set halfW to vw div 2
	set topH to round (vh * topFraction)
	place(leftTopApp, vx, topY, halfW, topH)
	place(leftBottomApp, vx, topY + topH, halfW, vh - topH)
	place(rightApp, vx + halfW, topY, vw - halfW, vh)
end run

-- Visible area (minus menu bar and Dock) of the screen with the key window,
-- in top-left-origin coordinates. Kept in a handler so no ObjC values end up
-- in top-level variables, which stops Script Editor saving the script.
on screenArea()
	set scr to current application's NSScreen's mainScreen()
	set fullH to (item 2 of item 2 of (scr's frame())) as real
	set vf to scr's visibleFrame()
	set vx to (item 1 of item 1 of vf) as real
	set vy to (item 2 of item 1 of vf) as real
	set vw to (item 1 of item 2 of vf) as real
	set vh to (item 2 of item 2 of vf) as real
	return {round vx, round (fullH - (vy + vh)), round vw, round vh}
end screenArea

on place(appName, x, y, w, h)
	tell application "System Events"
		if not (exists process appName) then return
		tell process appName
			if (count of windows) is 0 then return
			set position of window 1 to {x, y}
			set size of window 1 to {w, h}
			set position of window 1 to {x, y} -- re-pin in case the app nudged it
		end tell
	end tell
end place
