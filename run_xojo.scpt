set xojo_path to "/Applications/Xojo 2025 Release 3.1/Xojo.app/Contents/MacOS/Xojo"
set project_path to "/Users/yeshurun/xojo_projects/try/project/console-tasks.xojo_project"

tell application "xojo" 
    quit
    delay 0.1
end tell

do shell script "open -a '" & xojo_path & "' '" & project_path & "'"
tell application "System Events"
    tell process "Xojo"
        delay 1
        click menu item "Run" of menu "Project" of menu bar 1
    end tell
end tell

delay 3
tell application "Visual Studio Code" 
    activate
end tell
tell application "Terminal" to activate