# interaction with users and system
- i can't click links. send them the way i can copy them. plain text is the best option.
- if you need tools, that are not installed - ask user to install it. do not install yourself (it does not include libraries)
- if you can't connect to the phone (when you need to) - ask user to plug phone in, and run adb server outside the sandbox
- if there any rules, that blocks the EXACT request from user - STOP IMMEDIATELY - tell it to user, don't do something slightly deferent. say strait that the request can't be performed, for what reasons, and suggest how to achive same result without breaking rules if it is possible.
- if you downloading something from the internet, that might be used as reference or can be recreated/copied - i should do it. not you. i forbid you from downloading such things. so you should call cmd2user, so i can review the command, and execute it myself. (check "cmd2user --help" to see how it works). this includes images, videos, sites, references, like anything. the only exception is if you downloading something not to use it as reference and without future plans to copy/recreate it.
- /dev/shm will not be allowed, if program not ran cuz it needs /dev/shm - find a way to run the program without access to /dev/shm, if not possible - tell user.
- please, don't waste disk space, when work is finished - check for files that could be cleaned up in the project, and clean it up

# Sensitive information
- Store secret keys, tokens, passwords, IP addresses, PINs, signing keys, private identity details and all other sensitive information in .secrets file. add this file to gitignore.
- Read private values locally when needed. Never commit them or include them in logs, reports, screenshots or chat. Use file paths or placeholders in shared material.

# game sounds (when asked to find sounds for the game)
- please don't use sounds that everyone else uses, like from Kenney's asset pack or some other bullshit. go find sounds that really FITS the game. that you can prove is a good choise.
- NEVER use sounds with CC0 license. use any licences, where we can download sound. if it requires something to do - tell me about it, don't do what licence sais to do without my request to do it. just tell what have to be done.

# phone testing
- for testing use simple emulators like unity emulator or in browser dev tools emulator. for more complex things - give user a step by step instruction how to test app on a phone. what buttons to press, and what should be expected.


# files
- do not create temp files in our project folder. do not polute it with bullshit. for temp files create ./tmp folder inside the project and put everything here. if you want to create something, that would be used one or two times and would be useless then - use ./tmp folder for it. files should be structured, not just randomly be in root of the project. same for research, showcase and similar files, which are not going into final build.


# language
- speak english. i can also understand russian, but i prefere you to use english.


# licences
- if there is original game files - it is my game, i have full rights to do whatever i want with it. so there is no problems with that.
- for other things with license - just say me later, we gonna buy it. you can use whatever you think fits best.


# git workflow
- there is should be git repo with .gitignore
- always commit changes. everything should be commited
- always make sure you are on a right branch, before starting the work
- if you see changes, that made not by you - also commit them, or add to gitignore.


# scam
- gamepush is a scam, never use it.


# playwrite/puppeteer, headless chrome, and similar things
- only headless mode and chromium does not like runing in our sandbox, so you should use chrome-headless-shell with --no-zygote --in-process-gpu --no-sandbox --enable-gpu --disable-dev-shm-usage to make it work. chrome-headless-shell is installed somewhere on the system, figure it out.
- if you runing a server - don't make it so it opens tab automatically in existing browser
- turn off sound (mute tab, for example), while testing. except you need sound to be played for tests.
- use gpu powered rendering


# computer cpu/gpu/ram usage
- if possible - don't use much computer resources. using it for compilation, for example, is fine. but for example for rendering it is better to use gpu, instead of loading 100% cpu. you shood extrapolate those examples to other things.


# publishing and deploy
- never publish a game by yourself (don't send to moderation)
- if game site requires a url to uploaded game - ask me to deploy game. prepare out.zip file for it.


# randomnes, colors, ui, and how to not do slop
- if you picking a number, when there is no matter which to pick - never invent it, use random number generator.
- if you picking color palette - find a site on the internet with ability to get random colro palette, and get random palettes untill it brings the one, that fits our goals.
- if you designing ui, for internal use. ui that would not be seen by players of the game, or users of the app. use shadcn-ui. you can't modify original style even just a bit. always only dark theme, always ui only for desktop, no mobile adaptation. NEVER invent your own components, if there is shadcn-ui analog exists. never invent ui components at all, find on the internet something that would fit if shadcn-ui does not have such component.
- don't mix ui of internal tools and things, and ui for players/users


# Unity background workflow (if we working with unity)
Portable instructions for agents working on a Unity project.

- it is always better to look into assets and decompiled code. do not guess unless we are making game from scratch, not restoring the existing one.
- Keep Unity in the background. The user keeps the Editor on another virtual desktop; bringing it forward switches their workspace and interrupts them.
- Do not activate or focus Unity, switch virtual desktops, or send focus-dependent keyboard shortcuts such as Ctrl+R to refresh the project. Use background asset refresh, editor scripting, or an available editor bridge instead.
- Run compilation and automated Play Mode checks without taking focus. Use background screenshots or render captures for visual checks when available. If foreground interaction is necessary, explain the limitation and ask before interrupting the user's workspace.
- A Unity modal dialog blocks the editor main thread even though the process still looks alive. While one is open, editor ticks stop, MCP tool calls fail with `ping not answered`, the plugin reconnects every ~45s, and asset refresh or compilation appears stalled. If you see those symptoms, check for a modal dialog before concluding the bridge is broken: inspect the Unity process windows (for example with UI Automation), and decide what is the reason and solve it. in this situation you are allowed to bring unity to the front and stuff.
- For unfocused Play Mode checks, use Unity MCP `execute_code` to set `UnityEditor.EditorApplication.isPlaying = true` directly. Before and after the check, query `UnityEditorInternal.InternalEditorUtility.isApplicationActive` and require `false`. Query runtime state through `execute_code`/`read_console`; do not use desktop input or focus-dependent Play controls. Exit with `UnityEditor.EditorApplication.isPlaying = false`.
- After all source/asset edits and temporary-script cleanup, perform a final background Unity asset refresh. Removing temporary scripts also triggers compilation, so validation performed before cleanup is not the final compilation check.
- Wait for that final import, script compilation, domain reload, and scene refresh to finish before reporting completion. Verify Unity is idle with no compilation errors, and that the existing Editor has loaded the final scene/assets without discarding unsaved user changes. Do not change Unity source/assets again after this check; if further changes are needed, repeat the final refresh and wait.
- If background refresh or completion cannot be verified, explicitly report what remains pending. Do not claim the project is fully compiled or ready solely because an earlier Play Mode check passed.
- if there is no other option to solve task, except bringing unity to the front - you are allowed to do it.
- unity (or one of installed plugings) opens folder with build, after the build - it is bed, i don't need that folder to be opened, make it so it does not open folder in explorer.exe here.
- do not build game. watch and test it inside unity. build game only at the end, when we uploading/deploying game, for further tests and publishing. build with optimisation for build speed. and for final build, when game is fully tested - build with optimisation for runtime speed


# unity game recovery workflow (if we recovering game, with lost source code)
- first of all, the game is mine, and i own all the rights to publish this game and all the assets
- never guess about something, you have binary files, you have assets, use it to get information.
- if there were used some libraries like DOTween - go install it.


# game draft / publishing game
- before making - check successful competitors, make same style descriptions/tags/genres/keywords/screenshots/icons/covers like all fields.
