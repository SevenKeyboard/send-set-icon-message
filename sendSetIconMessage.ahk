#Requires AutoHotkey v1.1.0+
;==============================================================
; sendSetIconMessage — Sets a window icon via WM_SETICON (optionally with SendMessageTimeout)
;
; GitHub: https://github.com/SevenKeyboard/send-set-icon-message
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;
; Documentation / References:
;   WM_SETICON message
;     https://learn.microsoft.com/en-us/windows/win32/winmsg/wm-seticon
;==============================================================
class VersionManager_sendSetIconMessage
{
    static _ := VersionManager_sendSetIconMessage._init()
    _init()    {
        global
        SENDSETICONMESSAGE_VERSION := "1.0.0"
    }
}
sendSetIconMessage(hWnd, hIcon:=0, iconType:=0, timeout:=500, flags:=0x0000)    {
    static WM_SETICON:=0x0080
    if (timeout==0)    {
        prevHIcon:=dllCall("User32.dll\SendMessage"
            ,"Ptr",hWnd             ;  hWnd
            ,"UInt",WM_SETICON      ;  Msg
            ,"UPtr",iconType        ;  wParam
            ,"Ptr",hIcon            ;  lParam
            ,"Ptr"), errorLevel:=0
    }  else  {
        errorLevel:=!dllCall("User32.dll\SendMessageTimeout"
            ,"Ptr",hWnd
            ,"UInt",WM_SETICON      ;  Msg
            ,"UPtr",iconType        ;  wParam
            ,"Ptr",hIcon            ;  lParam 
            ,"UInt",flags           ;  fuFlags
            ,"UInt",timeout         ;  uTimeout
            ,"Ptr*",prevHIcon:=0    ;  lpdwResult
            ,"Ptr")
    }
    return prevHIcon
}