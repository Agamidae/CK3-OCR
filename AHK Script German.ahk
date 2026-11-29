; AutoHotkey-Skript für CK3-OCR (Deutsche QWERTZ-Tastatur)
; Basierend auf Agamidae/CK3-OCR
;
; Wichtige Tasten (QWERTZ):
;   ^ (Taste links neben 1, SC029) : Escape + OCR-Scan
;   - (Taste neben rechtem Shift)  : Linksklick + OCR-Scan
;   Strg + -                       : Strg-Klick + OCR-Scan
;   Umschalt + -                   : Maus auf Objekt bewegen (Tooltip) + OCR-Scan
;   # (Taste neben Enter)          : Rechtsklick + OCR-Scan
;   Strg + D                       : Tooltip schließen (Maus wegbewegen)
;   Strg + Umschalt + D            : Tooltip schließen + OCR-Scan
;   Strg + Umschalt + C            : Maus in Bildschirmmitte zentrieren
;   Umschalt + 1                   : Mitte zentrieren + Linksklick
;   Strg + 2                       : Mitte zentrieren + Rechtsklick (Armee bewegen)
;   Umschalt + 3                   : Mitte zentrieren + Umschalt-Rechtsklick (Wegpunkt)
;   Strg + G                       : Armeen in Bildschirmmitte auswählen
;   Umschalt + F12                 : Bestätigungstöne ein/aus
;   Strg + Feststelltaste / Strg + Einfg / Strg + Num-Einfg : NVDA-Taste wählen

; X-Koordinate von 1920px Breite auf aktuelle Bildschirmbreite skalieren
ScaleX(x)
{
 return Round(x * (A_ScreenWidth / 1920))
}

; Y-Koordinate von 1080px Höhe auf aktuelle Bildschirmhöhe skalieren
ScaleY(y)
{
 return Round(y * (A_ScreenHeight / 1080))
}

; ^ ist Strg, ! ist Alt, + ist Umschalt, # ist Win

; Nur aktiv, wenn Crusader Kings III im Vordergrund ist
#ifWinActive, ahk_exe ck3.exe

+F1::
SendInput, {Shift up}
SendInput, {PgUp}
return

+F2::
SendInput, {Shift up}
SendInput, {PgDn}
return

^CapsLock::
global OCR := "CAPS"
MsgBox NVDA-Taste ist auf Feststelltaste (CAPS LOCK) eingestellt
return

^Insert::
global OCR := "Insert"
MsgBox NVDA-Taste ist auf Einfg (Insert) eingestellt
return

^NumpadIns::
global OCR := "Num"
MsgBox NVDA-Taste ist auf Num-Einfg (Numpad Insert) eingestellt
return


RouteMouse()
{
  if (GetKeyState("NumLock", "T"))
  {
    SetNumLockState, Off
  }
  if ( OCR = "Num" )
  {
    SendInput, {NumpadIns down}
  }
  else if ( OCR = "CAPS" )
  {
    SendInput, {CapsLock down}
  }
  else
  {
    SendInput, {Insert down}
  }

  SendInput, {NumpadDiv}
  SendInput, {Shift M}
  Sleep, 50
  mousemove, 2, 2, 0, R

  if ( OCR = "Num" )
  {
    SendInput, {NumpadIns up}
  }
  else if ( OCR = "CAPS" )
  {
    SendInput, {CapsLock up}
  }
  else
  {
    SendInput, {Insert up}
  }
  return
}

OCR()
{
  if (GetKeyState("NumLock", "T"))
  {
    SetNumLockState, Off
  }
  if ( OCR = "Num" )
  {
    SendInput, {NumpadIns down}
  }
  else if ( OCR = "CAPS" )
  {
    SendInput, {CapsLock down}
  }
  else
  {
    SendInput, {Insert down}
  }

  SendInput, r

  if ( OCR = "Num" )
  {
    SendInput, {NumpadIns up}
  }
  else if ( OCR = "CAPS" )
  {
    SendInput, {CapsLock up}
  }
  else
  {
    SendInput, {Insert up}
  }
  return
}

; Taste links neben 1 (^ auf deutscher QWERTZ-Tastatur): OCR neu starten
SC029::
Send, {Escape}
OCR()
return

; Linksklick (- neben rechter Umschalttaste)
-::
RouteMouse()

Sleep, 50
Click
Sleep, 300
mousemove, % ScaleX("1919"), 0, 0
Send, {Escape}

OCR()
return

; Strg-Klick
^-::
RouteMouse()

Sleep, 50
ControlClick
Sleep, 300
mousemove, % ScaleX("1919"), 0, 0
Send, {Escape}

OCR()
return

; Maus auf Objekt bewegen (Tooltip anzeigen) und neu scannen
+-::
RouteMouse()
Sleep, 300
Send, {Escape}

OCR()
return

; Rechtsklick (# neben Enter auf deutscher Tastatur)
SC02B::
RouteMouse()

Sleep, 50
Click, Right
Sleep, 300
mousemove, % ScaleX("1919"), 0, 0
Send, {Escape}

OCR()
return

; Hoch- und Runterscrollen mit Umschalt + Pfeiltasten
+Down::
Send {WheelDown 10}
return

+Up::
Send {WheelUp 10}
return

; Soundeffekte umschalten mit Umschalt + F12
+F12::
T := !T
return

; Strg + Umschalt + C zentriert die Maus
^+c::
mousemove, % ScaleX("960"), ScaleY("540"), 0
MouseGetPos, xpos, ypos
if (ScaleX(xpos) = 960 and ScaleY(ypos) = 540 and !T )
{
  SoundPlay, C:\Windows\media\Windows Ding.wav
}
return

; Tooltip schließen und neu scannen mit Strg + Umschalt + D
^+d::
mousemove, % ScaleX("1919"), 0, 0
if !T
  SoundPlay, C:\Windows\media\Windows Recycle.wav
Sleep, 300
Send, {Escape}

OCR()
return

; Tooltip schließen mit Strg + D
^d::
mousemove, % ScaleX("1919"), 0, 0
if !T
  SoundPlay, C:\Windows\media\Windows Recycle.wav
return

; Umschalt + 1 zentriert die Maus, klickt und bewegt sie wieder weg
+1::
mousemove, % ScaleX("960"), ScaleY("540"), 0
MouseGetPos, xpos, ypos
if ( ScaleX(xpos) = 960 AND ScaleY(ypos) = 540 AND !T)
{
  SoundPlay, C:\Windows\media\Windows Ding.wav
}
Click
Sleep, 100
mousemove, % ScaleX("1919"), 0, 0
return

; Strg + 2 zentriert die Maus und führt einen Rechtsklick aus
^2::
mousemove, % ScaleX("960"), ScaleY("540"), 0
MouseGetPos, xpos, ypos
if (ScaleX(xpos) = 960 and ScaleY(ypos) = 540 and !T)
{
  SoundPlay, C:\Windows\media\Windows Ding.wav
}
Click, Right
Sleep, 100
mousemove, % ScaleX("1919"), 0, 0
return

; Umschalt + 3 zentriert die Maus und führt Umschalt + Rechtsklick aus
+3::
mousemove, % ScaleX("960"), ScaleY("540"), 0
MouseGetPos, xpos, ypos
if (ScaleX(xpos) = 960 and ScaleY(ypos) = 540 and !T)
{
  SoundPlay, C:\Windows\media\Windows Default.wav
}
SendInput {ShiftDown}
Click, Right
SendInput {ShiftUp}
Sleep, 100
mousemove, % ScaleX("1919"), 0, 0
return

; Strg + G wählt Armeen in der Bildschirmmitte aus
^g::
mousemove, % ScaleX("700"), ScaleY("300"), 0
SendInput {LButton down}
Sleep, 150
mousemove, % ScaleX("1200"), ScaleY("800"), 0
Sleep, 150
SendInput {LButton up}
Sleep, 150
mousemove, % ScaleX("1919"), 0, 0
return

#ifWinActive
