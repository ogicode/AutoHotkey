#Requires AutoHotkey v2.0
#SingleInstance Force

global inSearch := false

#HotIf WinActive("ahk_exe PBIDesktop.exe")
!q:: {
    global inSearch
    KeyWait "Alt"                 ; čeka da pustiš Alt
    ClickAt(0.457, 18)            ; Search polje
    inSearch := true
}

#HotIf inSearch && WinActive("ahk_exe PBIDesktop.exe")
Esc:: {
    global inSearch
    inSearch := false
    Send "{Esc}"                  ; zatvara rezultate
    Sleep 100
    ClickAt(0.80, 50)             ; prazan prostor desno od tabova
}
~LButton::
~Enter:: {
    global inSearch
    inSearch := false             ; već si izašao iz pretrage
}
#HotIf

ClickAt(xPart, yPos) {
    CoordMode "Mouse", "Screen"
    MouseGetPos &oldX, &oldY
    CoordMode "Mouse", "Client"
    WinGetClientPos ,, &w,, "A"
    Click Round(w * xPart), Round(yPos * A_ScreenDPI / 96)
    CoordMode "Mouse", "Screen"
    MouseMove oldX, oldY, 0       ; vraća miš gdje je bio
}