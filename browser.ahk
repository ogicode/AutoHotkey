; ctrl+1 to alt+1 in browsers
#Requires AutoHotkey v2.0
#SingleInstance Force

GroupAdd "Browsers", "ahk_exe chrome.exe"
GroupAdd "Browsers", "ahk_exe brave.exe"

#HotIf WinActive("ahk_group Browsers")
!t::Send "^t"        ; new tab
!w::Send "^w"        ; close tab
!l::Send "^l"        ; select search
!1::Send "^1"        ; tab 1
!2::Send "^2"
!3::Send "^3"
!4::Send "^4"
!5::Send "^5"
!6::Send "^6"
!7::Send "^7"
!8::Send "^8"
!9::Send "^9"        ; last tab
#HotIf