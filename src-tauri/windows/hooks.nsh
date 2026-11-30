; Startup + microsoft-todo-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Microsoft To Do" '"$INSTDIR\Microsoft To Do.exe"'
  WriteRegStr HKCU "Software\Classes\microsoft-todo-windows" "" "URL:Microsoft To Do"
  WriteRegStr HKCU "Software\Classes\microsoft-todo-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\microsoft-todo-windows\shell\open\command" "" '"$INSTDIR\Microsoft To Do.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Microsoft To Do"
  DeleteRegKey HKCU "Software\Classes\microsoft-todo-windows"
!macroend
