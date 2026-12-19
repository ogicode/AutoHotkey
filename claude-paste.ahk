; Right Shift: copies the right half of the screen to the clipboard,
; then switches to the Claude desktop app and pastes it.
; EU Keyboard
#Requires AutoHotkey v2.0
#SingleInstance Force
SetTitleMatchMode 2

target := "ahk_exe claude.exe"            ; Chrome: "Claude ahk_exe chrome.exe"

RShift:: {       ; right Shift
    CaptureRightHalf()
    if WinExist(target) {
        WinActivate
        WinWaitActive(, , 2)
        Sleep 200
        Send "^v"
    }
}

CaptureRightHalf() {
    x := A_ScreenWidth // 2
    w := A_ScreenWidth - x
    h := A_ScreenHeight

    hdcScreen := DllCall("GetDC", "ptr", 0, "ptr")
    hdcMem    := DllCall("CreateCompatibleDC", "ptr", hdcScreen, "ptr")
    hbm       := DllCall("CreateCompatibleBitmap", "ptr", hdcScreen, "int", w, "int", h, "ptr")
    obm       := DllCall("SelectObject", "ptr", hdcMem, "ptr", hbm, "ptr")

    ; SRCCOPY | CAPTUREBLT
    DllCall("BitBlt", "ptr", hdcMem, "int", 0, "int", 0, "int", w, "int", h
          , "ptr", hdcScreen, "int", x, "int", 0, "uint", 0x40CC0020)

    DllCall("SelectObject", "ptr", hdcMem, "ptr", obm)
    DllCall("DeleteDC", "ptr", hdcMem)
    DllCall("ReleaseDC", "ptr", 0, "ptr", hdcScreen)

    DllCall("OpenClipboard", "ptr", A_ScriptHwnd)
    DllCall("EmptyClipboard")
    DllCall("SetClipboardData", "uint", 2, "ptr", hbm)   ; CF_BITMAP
    DllCall("CloseClipboard")
}