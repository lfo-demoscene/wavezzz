' lfo - WaVeZzZ (Source Code)
' coded entirely in QB64 Phoenix Edition

' screen resolution is 320x200, 256 colours

DefInt A-Z
_Title "lfo - WaVeZzZ"
Screen 13
Def Seg = &HA000

Dim x As Integer, y As Integer
Dim t As Single
Dim c As Integer
Dim ofs As Long
t = 0

_FullScreen _SquarePixels
Do
    Color 12
    Locate 6, 4
    Print "WARNING: CONTAINS FLASHING COLOURS"
    Color 11
    Locate 8, 2
    Print "--------------------------------------"
    Locate 10, 3
    Print "all code written by lfo/VyRaL^HF^RSE"
    Locate 12, 8
    Print "made for the Revision 2026"
    Locate 13, 11
    Print "PC demo competition."
    Locate 15, 3
    Print "press any key to start or stop intro"
    Locate 17, 2
    Print "--------------------------------------"
    Color 12
    Locate 19, 4
    Print "WARNING: CONTAINS FLASHING COLOURS"


Loop Until InKey$ <> ""

Do
    t = t + .00125
    frameCount = frameCount + .1
    ofs = 0
    For y = 0 To 319 Step 1
        For x = 0 To 199 Step 1
            c = 127 * (Sin((x * .01) + t) * Sin((y * .01) + t))
            Poke ofs, c
            ofs = ofs + 1
        Next x
    Next y

Loop Until InKey$ <> ""

Def Seg
