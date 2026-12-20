; Team: NewBee
; Members:
;     1. Zizhou Lin  999019813
;     2. Rongqin Liu 999019847
;     3. Ruijia Yang 999020175

INCLUDE "hardware.inc"
INCLUDE "data.inc"


SECTION "Header", ROM0[$0100]
jp EntryPoint

    ds $150 - @, 0
    
EntryPoint:
  call WaitVBlank
  ld a, 0
  ld [rLCDC], a
  
  ld a,  %11100100 ; set black and white palette
  ld [rOBP0], a


Title_Loop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  call   CopyBgTileDataToVRAM
  call   CopyTileDataToVRAM
  ld hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  call   InitializeObjects
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
.Title_LoopMain:
  call readKeys
  call UpdateArr
  ld hl, ShadowOAM
  call ResetOAM
  call TranslateArrToShadowOAM1
  call IfTitlePressA
  call WaitVBlank
  call CopyShadowOAMtoOAM
  jp .Title_LoopMain


Chose_Loop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  call   CopyChoseBgTileDataToVRAM
  call   CopyTileDataToVRAM
  ld hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  call   InitializeObjects
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
.Chose_LoopMain:
  call readKeys
  call UpdateArr
  ld hl, ShadowOAM
  call ResetOAM
  call TranslateArrToShadowOAM1
  call IfChosePressA
  call WaitVBlank
  call CopyShadowOAMtoOAM
  jp .Chose_LoopMain

Pause_Loop:
  ld a, DELAY
  ld [delayCounter], a
  ld a, 0
  ld [AnimationCount], a
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  call   CopyPauseBgTileDataToVRAM
  call   CopyTileDataToVRAM
  ld hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  call   InitializeObjects
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
.Pause_LoopMain:
  call readKeys
  call UpdateArr
  call TranslateArrToShadowOAM
  call UpdateAnimation
  call IfPausePressA
  call WaitVBlank
  call CopyShadowOAMtoOAM
  jp .Pause_LoopMain

Instructions_Loop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  call CopyInstructionsBgTileDataToVRAM
  call   CopyTileDataToVRAM
  ld hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  call   InitializeObjects
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
.Instructions_LoopMain:
  call readKeys
  call UpdateArr
  call TranslateArrToShadowOAM
  call IfInstructionsPressA
  call WaitVBlank
  call CopyShadowOAMtoOAM
  jp .Instructions_LoopMain

level1_MainLoop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  ld de, MainLoopBackground1
  ld bc, MainLoopBackgroundEnd1 - MainLoopBackground1
  call CopyBgMainLoopDataToVRAM
  call CopyTileDataToVRAM
  call ResetVariables_level1
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  
.level1MainLoop:
  call ResetChangingPointsAddress
  call readKeys
  call CopyCoordToShadowOAM_level
  call IfGameJumpToWin
  call IfGamePressA
  call IfGame1PressEnter
  call UpdateObjects
  call WaitVBlank
  call DisappearPoint
  call ReappearPoint
  call CopyShadowOAMtoOAM
  jp .level1MainLoop


level2_MainLoop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  ld de, MainLoopBackground2
  ld bc, MainLoopBackgroundEnd2 - MainLoopBackground2
  call CopyBgMainLoopDataToVRAM
  call CopyTileDataToVRAM
  call ResetVariables_level2
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  
.level2MainLoop:
	call ResetChangingPointsAddress
  call readKeys
  call CopyCoordToShadowOAM_level
  call IfGameJumpToWin
  call IfGamePressA
  call IfGame2PressEnter
  call UpdateObjects
  call WaitVBlank
  call DisappearPoint
	call ReappearPoint
  call CopyShadowOAMtoOAM
  jp .level2MainLoop 

level3_MainLoop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  ld de, MainLoopBackground3
  ld bc, MainLoopBackgroundEnd3 - MainLoopBackground3
  call CopyBgMainLoopDataToVRAM
  call CopyTileDataToVRAM
  call ResetVariables_level3
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
.level3MainLoop:
	call ResetChangingPointsAddress
  call readKeys
  call CopyCoordToShadowOAM_level
  call IfGameJumpToWin
  call IfGamePressA
  call IfGame3PressEnter
  call UpdateObjects
  call WaitVBlank
  call DisappearPoint
	call ReappearPoint
  call CopyShadowOAMtoOAM
  jp .level3MainLoop 

level4_MainLoop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  ld de, MainLoopBackground4
  ld bc, MainLoopBackgroundEnd4 - MainLoopBackground4
  call CopyBgMainLoopDataToVRAM
  call CopyTileDataToVRAM
  call ResetVariables_level4
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a

.level4MainLoop:
	call ResetChangingPointsAddress
  call readKeys
  call CopyCoordToShadowOAM_level
  call IfGameJumpToWin
  call IfGamePressA
  call IfGame4PressEnter
  call UpdateObjects
  call WaitVBlank
	call DisappearPoint
	call ReappearPoint
  call CopyShadowOAMtoOAM
  jp .level4MainLoop

level5_MainLoop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  ld de, MainLoopBackground5
  ld bc, MainLoopBackgroundEnd5 - MainLoopBackground5
  call CopyBgMainLoopDataToVRAM
  call CopyTileDataToVRAM
  call ResetVariables_level5
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a

.level5MainLoop:
	call ResetChangingPointsAddress
  call readKeys
  call CopyCoordToShadowOAM_level
  call IfGameJumpToWin
  call IfGamePressA
  call IfGame5PressEnter
  call UpdateObjects
  call WaitVBlank
	call DisappearPoint
	call ReappearPoint
  call CopyShadowOAMtoOAM
  jp .level5MainLoop

level6_MainLoop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  ld de, MainLoopBackground6
  ld bc, MainLoopBackgroundEnd6 - MainLoopBackground6
  call CopyBgMainLoopDataToVRAM
  call CopyTileDataToVRAM
  call ResetVariables_level6
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a

.level6MainLoop:
	call ResetChangingPointsAddress
  call readKeys
  call CopyCoordToShadowOAM_level
  call IfGameJumpToWin
  call IfGamePressA
  call IfGame6PressEnter
  call UpdateObjects
  call WaitVBlank
	call DisappearPoint
	call ReappearPoint
  call CopyShadowOAMtoOAM
  jp .level6MainLoop

Win_MainLoop:
  ld a, LCDCF_OFF | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
  ld sp, $FFFE   ; clear the stack
  call CopyBgWinLoopDataToVRAM1
  call CopyTileDataToVRAM
  ld hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  call   InitializeObjects
  ld a, LCDCF_ON | LCDCF_OBJON | LCDCF_BGON | LCDCF_BG8000
  ld [rLCDC], a
.Win_LoopMain:
  call readKeys
  call UpdateArr
  ld hl, ShadowOAM
  call ResetOAM
  call TranslateArrToShadowOAM1
  call TranslateCounterOnesDigit
  call TranslateCounterTensHundersDigits
  call TranslateCounterIdToShadowOAM
  call TranslateBoxOnesDigit
  call TranslateBoxTensHundersDigits
  call TranslateBoxIdToShadowOAM
  call IfWinPressA
  call WaitVBlank
  call CopyShadowOAMtoOAM
  jp .Win_LoopMain


SECTION "Functions",ROM0

;##############################################################################
;==============================================================================
;##############################################################################
; Reset function for every games

ResetVariables_level1:
  ld     hl, Coord
  ld     [hl],128;initailize character Y
  inc    hl
  ld     [hl],24;initailize character X
  inc    hl
  ld     [hl],112;initailize Box1 Y
  inc    hl
  ld     [hl],40;initailize Box1 X
  inc    hl
  ld     [hl],112;initailize Box2 Y
  inc    hl
  ld     [hl],56;initailize Box2 X
  inc    hl
  ld     [hl],96;initailize Box3 Y
  inc    hl
  ld     [hl],40;initailize Box3 X
  ld     hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  
  ld     a, WALLCOUNT_level1
  ld     [WallAddressLength], a
  ld     a,BOXESCOUNT_level1
  ld     [BoxCount],a
  
  ld   hl, BoxesBackgroundAddress
  ld   de, BoxesBackgroundAddress_1
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, PointsBackgroundAddress
  ld   de, PointsBackgroundAddress_1
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, WallCoord
  ld   de, WallCoord1
  ld   a,  [WallAddressLength]
  add  a,  a
  call CopyArray
   
  ld     a,  0
  ld     [previous],a
  ld     [current],a
  ld     [score],a
  ld     [CharaMovingCount],a
  ld     [BoxesMovingCount],a
  ret
 
ResetVariables_level2:
  ld     hl, Coord
  ld     [hl],128;initailize character Y
  inc    hl
  ld     [hl],136;initailize character X
  inc    hl
  ld     [hl],64;initailize Box1 Y
  inc    hl
  ld     [hl],72;initailize Box1 X
  inc    hl
  ld     [hl],80;initailize Box2 Y
  inc    hl
  ld     [hl],72;initailize Box2 X
  inc    hl
  ld     [hl],96;initailize Box3 Y
  inc    hl
  ld     [hl],56;initailize Box3 X
  inc    hl
  ld     [hl],96;initailize Box4 Y
  inc    hl
  ld     [hl],88;initailize Box4 X
  inc    hl
  ld     [hl],96;initailize Box5 Y
  inc    hl
  ld     [hl],120;initailize Box5 X
  ld     hl, _OAMRAM
	call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  
  ld     a, WALLCOUNT_level2
  ld     [WallAddressLength], a
  ld     a,BOXESCOUNT_level2
  ld     [BoxCount],a
  
  ld   hl, WallCoord
  ld   de, WallCoord2
  ld   a,  [WallAddressLength]
  add  a,  a
  call CopyArray
  
  ld   hl, BoxesBackgroundAddress
  ld   de, BoxesBackgroundAddress_2
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, PointsBackgroundAddress
  ld   de, PointsBackgroundAddress_2
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
   
  ld     a,0
  ld     [previous],a
  ld     [current],a
  ld     [score],a
  ld     [CharaMovingCount],a
  ld     [BoxesMovingCount],a
  ret


ResetVariables_level3:
  ld     hl, Coord
  ld     [hl],32;initailize character Y
  inc    hl
  ld     [hl],72;initailize character X
  inc    hl
  ld     [hl],48;initailize Box1 Y
  inc    hl
  ld     [hl],56;initailize Box1 X
  inc    hl
  ld     [hl],64;initailize Box2 Y
  inc    hl
  ld     [hl],56;initailize Box2 X
  inc    hl
  ld     [hl],80;initailize Box3 Y
  inc    hl
  ld     [hl],56;initailize Box3 X
  ld     hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  
  ld     a, WALLCOUNT_level3
  ld     [WallAddressLength], a
  ld     a,BOXESCOUNT_level3
  ld     [BoxCount],a
  
  ld   hl, BoxesBackgroundAddress
  ld   de, BoxesBackgroundAddress_3
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, PointsBackgroundAddress
  ld   de, PointsBackgroundAddress_3
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, WallCoord
  ld   de, WallCoord3
  ld   a,  [WallAddressLength]
  add  a,  a
  call CopyArray
 
  ld     a,  0
  ld     [previous],a
  ld     [current],a
  ld     [score],a
  ld     [CharaMovingCount],a
  ld     [BoxesMovingCount],a
  ret 

ResetVariables_level4:
  ld     hl, Coord
  ld     [hl],64;initailize character Y
  inc    hl
  ld     [hl],24;initailize character X
  inc    hl
  ld     [hl],64;initailize Box1 Y
  inc    hl
  ld     [hl],40;initailize Box1 X
  inc    hl
  ld     [hl],64;initailize Box2 Y
  inc    hl
  ld     [hl],56;initailize Box2 X
  inc    hl
  ld     [hl],64;initailize Box3 Y
  inc    hl
  ld     [hl],72;initailize Box3 X
  inc    hl
  ld     [hl],64;initailize Box4 Y
  inc    hl
  ld     [hl],88;initailize Box4 X
  ld     hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  
  ld     a, WALLCOUNT_level4
  ld     [WallAddressLength], a
  ld     a,BOXESCOUNT_level4
  ld     [BoxCount],a
  
  ld   hl, BoxesBackgroundAddress
  ld   de, BoxesBackgroundAddress_4
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, PointsBackgroundAddress
  ld   de, PointsBackgroundAddress_4
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, WallCoord
  ld   de, WallCoord4
  ld   a,  [WallAddressLength]
  add  a,  a
  call CopyArray
  
  ld     a,  3
  ld     [score],a    ; This level has 3 points been overlap at beginning, so score need a special initialization.
  ld     a,  0
  ld     [previous],a
  ld     [current],a
  ld     [CharaMovingCount],a
  ld     [BoxesMovingCount],a
  ret

ResetVariables_level5:
  ld     hl, Coord
  ld     [hl],32;initailize character Y
  inc    hl
  ld     [hl],56;initailize character X
  inc    hl
  ld     [hl],64;initailize Box1 Y
  inc    hl
  ld     [hl],56;initailize Box1 X
  inc    hl
  ld     [hl],96;initailize Box2 Y
  inc    hl
  ld     [hl],40;initailize Box2 X
  inc    hl
  ld     [hl],96;initailize Box3 Y
  inc    hl
  ld     [hl],56;initailize Box3 X
  ld     hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  
  ld     a, WALLCOUNT_level5
  ld     [WallAddressLength], a
  ld     a,BOXESCOUNT_level5
  ld     [BoxCount],a
  
  ld   hl, BoxesBackgroundAddress
  ld   de, BoxesBackgroundAddress_5
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, PointsBackgroundAddress
  ld   de, PointsBackgroundAddress_5
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, WallCoord
  ld   de, WallCoord5
  ld   a,  [WallAddressLength]
  add  a,  a
  call CopyArray
 
  ld     a,  0
  ld     [previous],a
  ld     [current],a
  ld     [score],a
  ld     [CharaMovingCount],a
  ld     [BoxesMovingCount],a
  ret

ResetVariables_level6:
  ld     hl, Coord
  ld     [hl],48;initailize character Y
  inc    hl
  ld     [hl],40;initailize character X
  inc    hl
  ld     [hl],48;initailize Box1 Y
  inc    hl
  ld     [hl],56;initailize Box1 X
  inc    hl
  ld     [hl],64;initailize Box2 Y
  inc    hl
  ld     [hl],72;initailize Box2 X
  inc    hl
  ld     [hl],80;initailize Box3 Y
  inc    hl
  ld     [hl],72;initailize Box3 X
  inc    hl
  ld     [hl],112;initailize Box4 Y
  inc    hl
  ld     [hl],24;initailize Box4 X
  inc    hl
  ld     [hl],112;initailize Box5 Y
  inc    hl
  ld     [hl],56;initailize Box5 X
  inc    hl
  ld     [hl],112;initailize Box6 Y
  inc    hl
  ld     [hl],72;initailize Box6 X
  inc    hl
  ld     [hl],112;initailize Box7 Y
  inc    hl
  ld     [hl],88;initailize Box7 X
  ld     hl, _OAMRAM
  call   ResetOAM
  ld     hl, ShadowOAM
  call   ResetOAM
  
  ld     a, WALLCOUNT_level6
  ld     [WallAddressLength], a
  ld     a,BOXESCOUNT_level6
  ld     [BoxCount],a
  
  ld   hl, BoxesBackgroundAddress
  ld   de, BoxesBackgroundAddress_6
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, PointsBackgroundAddress
  ld   de, PointsBackgroundAddress_6
  ld   a,  [BoxCount]
  add  a,  a
  call CopyArray
  
  ld   hl, WallCoord
  ld   de, WallCoord6
  ld   a,  [WallAddressLength]
  add  a,  a
  call CopyArray
 
  ld     a,  0
  ld     [previous],a
  ld     [current],a
  ld     [score],a
  ld     [CharaMovingCount],a
  ld     [BoxesMovingCount],a
  ret

; end of reset functions
;##############################################################################
;==============================================================================
;##############################################################################


InitializeObjects:
  ld hl, Arr
  ld a, 48
  ld [hl], a
  inc hl;X
  ld a, 40
  ld [hl], a
  inc hl
  ld [hl],112
  inc hl
  ld [hl],48
  inc hl
  ld [hl],112
  inc hl
  ld [hl],64
  inc hl
  ld [hl],112
  inc hl
  ld [hl],80
  inc hl
  ld [hl],112
  inc hl
  ld [hl],96
  inc hl
  ld [hl],112
  inc hl
  ld [hl],112
  inc hl
  ld [hl],120
  inc hl
  ld [hl],113
  inc hl
  ld [hl],128
  inc hl
  ld [hl],112
  inc hl
  ld [hl],128
  inc hl
  ld [hl],96
  inc hl
  ld [hl],128
  inc hl
  ld [hl],80
  inc hl
  ld [hl],128
  inc hl
  ld [hl],64
  inc hl
  ld [hl],128
  inc hl
  ld [hl],48
  inc hl
  ld [hl],120
  inc hl
  ld [hl],47
  call TranslateArrToShadowOAM
  ret


TranslateArrToShadowOAM:
  ld hl, Arr ; hl points to first Arr number
  ld b, MouseMETAOBJECT
  ld de, ShadowOAM
.loop:
  ld a, [hl] 
  ld [de], a ; change y1 to Y1   and y5 to Y2
  inc de
  inc hl
  ld a, [hl]
  ld [de] ,a ; change x1 to X1 and ....
  dec hl
  inc de
  ld a, 25
  ld [de], a ; change id
  inc de
  inc de
  ld a, [hl]
  ld [de], a ; change y2 to Y1
  inc de
  inc hl
  ld a, [hl]
  add a, 8
  ld [de], a ; change x2 to X1 + 8
  dec hl
  inc de
  ld a, 26
  ld [de], a ; change id
  inc de
  inc de
  ld a, [hl]
  add a, 8
  ld [de], a ; change y3 to Y1 + 8
  inc hl
  inc de
  ld a, [hl]
  ld [de], a ; change x3 to X1
  dec hl
  inc de
  ld a, 27
  ld [de], a ; change id
  inc de
  inc de
  ld a, [hl]
  add a, 8
  ld [de], a ; change y4 to Y1
  inc hl
  inc de
  ld a, [hl]
  add a, 8
  ld [de], a ; change x4 to X1
  ; at this point hl points X1 and de points x4
  inc de
  ld a, 28
  ld [de], a ; change id
  inc de
  inc de
  inc hl
  ; hl points Y2 and
  dec b
  jr nz, .loop
  ret 

TranslateArrToShadowOAM1:
  ld hl, Arr ; hl points to first Arr number
  ld b, MouseMETAOBJECT
  ld de, ShadowOAM
.loop:
  ld a, [hl] 
  ld [de], a ; change y1 to Y1   and y5 to Y2
  inc de
  inc hl
  ld a, [hl]
  ld [de] ,a ; change x1 to X1 and ....
  dec hl
  inc de
  ld a, 25
  ld [de], a ; change id
  inc de
  inc de
  ld a, [hl]
  ld [de], a ; change y2 to Y1
  inc de
  inc hl
  ld a, [hl]
  add a, 8
  ld [de], a ; change x2 to X1 + 8
  dec hl
  inc de
  ld a, 26
  ld [de], a ; change id
  inc de
  inc de
  ld a, [hl]
  add a, 8
  ld [de], a ; change y3 to Y1 + 8
  inc hl
  inc de
  ld a, [hl]
  ld [de], a ; change x3 to X1
  dec hl
  inc de
  ld a, 27
  ld [de], a ; change id
  inc de
  inc de
  ld a, [hl]
  add a, 8
  ld [de], a ; change y4 to Y1
  inc hl
  inc de
  ld a, [hl]
  add a, 8
  ld [de], a ; change x4 to X1
  ; at this point hl points X1 and de points x4
  inc de
  ld a, 28
  ld [de], a ; change id
  inc de
  inc de
  inc hl
  ; hl points Y2 and
  dec b
  jr nz, .loop
  call IfOnPlayGameOrMenue
  cp 73
  ret nz
  ld hl, Arr
  inc hl
  inc hl
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,56
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,56
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,56
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,56
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,56
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,57
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,58
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,58
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,58
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,58
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,58
  ld [de],a;id
  inc de
  inc de
  ld a,[hl];get y
  inc hl
  ld [de],a;y
  inc de
  ld a,[hl];get x
  inc hl
  ld [de],a;x
  inc de
  ld a,55
  ld [de],a;id
  inc de
  inc de
  ret

TranslateCounterOnesDigit:
  ld hl, CharaMovingCount
  ld a, [hl]
  ld b, 0
.loop:
  cp 10
  jr c, .done
  sub 10
  inc b
  jr .loop
.done:
  ld hl, CounterDigit
  inc hl
  inc hl
  ld [hl], a
  ret

TranslateBoxOnesDigit:
  ld hl, BoxesMovingCount
  ld a, [hl]
  ld b, 0
.loop:
  cp 10
  jr c, .done
  sub 10
  inc b
  jr .loop
.done:
  ld hl, BoxCounterDigit
  inc hl
  inc hl
  ld [hl], a
  ret

TranslateCounterTensHundersDigits:
  ld a, b
  ld b, 0
.loop:
  cp 10
  jr c, .done
  sub 10
  inc b
  jr .loop
.done:
  ld hl, CounterDigit
  ld [hl], b ; hunders
  inc hl
  ld [hl], a ;tens
  call TranslateCounterToID
  ret

TranslateBoxTensHundersDigits:
  ld a, b
  ld b, 0
.loop:
  cp 10
  jr c, .done
  sub 10
  inc b
  jr .loop
.done:
  ld hl, BoxCounterDigit
  ld [hl], b ; hunders
  inc hl
  ld [hl], a ;tens
  call TranslateBoxCounterToID
  ret

TranslateBoxCounterToID:
  ld hl, BoxCounterDigit
  ld a, 67
  ld b, [hl] ; hunders digit
  add a, b
  ld hl, BoxCounterID
  ld [hl], a
  ld hl, BoxCounterDigit
  inc hl
  ld a, 67
  ld b, [hl] ; tens digit
  add a, b
  ld hl, BoxCounterID
  inc hl
  ld [hl], a
  ld hl, BoxCounterDigit
  inc hl
  inc hl
  ld a, 67
  ld b, [hl] ; ones digit
  add a, b
  ld hl, BoxCounterID
  inc hl
  inc hl
  ld [hl], a
  ret

TranslateCounterToID:
  ld hl, CounterDigit
  ld a, 67
  ld b, [hl] ; hunders digit
  add a, b
  ld hl, CounterID
  ld [hl], a
  ld hl, CounterDigit
  inc hl
  ld a, 67
  ld b, [hl] ; tens digit
  add a, b
  ld hl, CounterID
  inc hl
  ld [hl], a
  ld hl, CounterDigit
  inc hl
  inc hl
  ld a, 67
  ld b, [hl] ; ones digit
  add a, b
  ld hl, CounterID
  inc hl
  inc hl
  ld [hl], a
  ret

TranslateCounterIdToShadowOAM:
  ld hl, ShadowOAM
  ld d, 0
  ld e, 64
  add hl, de
  ; now hl points to ShadowOAM big 17-th position
  ld a, 16
  ld [hl], a ; change hunders tile Y coord
  inc hl
  ld a, 88
  ld [hl], a ; change hunders tile X coord
  inc hl
  ld de, CounterID
  ld a, [de]
  ld [hl], a
  inc hl
  inc hl
  ld a, 16
  ld [hl], a
  inc hl
  ld a, 96
  ld [hl], a
  inc hl
  inc de
  ld a, [de]
  ld [hl], a
  inc hl
  inc hl
  ld a, 16
  ld [hl], a
  inc hl
  ld a, 104
  ld [hl], a
  inc de
  inc hl
  ld a, [de]
  ld [hl], a
  ret

TranslateBoxIdToShadowOAM:
  ld hl, ShadowOAM
  ld d, 0
  ld e, 76
  add hl, de
  ; now hl points to ShadowOAM big 20-th position
  ld a, 32
  ld [hl], a ; change hunders tile Y coord
  inc hl
  ld a, 88
  ld [hl], a ; change hunders tile X coord
  inc hl
  ld de, BoxCounterID
  ld a, [de]
  ld [hl], a
  inc hl
  inc hl
  ld a, 32
  ld [hl], a
  inc hl
  ld a, 96
  ld [hl], a
  inc hl
  inc de
  ld a, [de]
  ld [hl], a
  inc hl
  inc hl
  ld a, 32
  ld [hl], a
  inc hl
  ld a, 104
  ld [hl], a
  inc de
  inc hl
  ld a, [de]
  ld [hl], a
  ret

IfOnPlayGameOrMenue:
  ld hl,  Arr
  ld  a,  [hl]
  cp  112
  ld a,17
  ret nz
  inc hl
  ld  a,  [hl]
  cp 40
  jp z, IfOnPlayGameOrMenueEnd
  cp 56
  jp z, IfOnPlayGameOrMenueEnd
  cp 72
  jp z, IfOnPlayGameOrMenueEnd
  cp 88
  jp z, IfOnPlayGameOrMenueEnd
  cp 104
  ld a,17
  ret nz
 IfOnPlayGameOrMenueEnd:
  ld a, 73
  ret
  
  
UpdateObjects:
  call MayBeRightMoveBox
  call MayBeLeftMoveBox
  call MayBeUpMoveBox
  call MayBeDownMoveBox
  ret



UpdateArr:
  ld hl, current
  bit 4, [hl]
  call nz, GoRightM
  ld hl, current
  bit 5, [hl]
  call nz, GoLeftM
  ld hl, current
  bit 6, [hl]
  call nz, GoUpM
  ld hl, current
  bit 7, [hl]
  call nz, GoDownM
  ret

CopyInstructionsBgTileDataToVRAM:
  ld de, InstructionsBackGround
  ld hl, _SCRN0
  ld bc, InstructionsBackGroundEnd - InstructionsBackGround
.copy:
  ld a,[de]
  inc de
  ld [hl],a
  inc hl
  dec bc
  ld a,b
  or c
  jr nz, .copy
  ret

CopyPauseBgTileDataToVRAM:
  ld de, PauseBackGround
  ld hl, _SCRN0
  ld bc, PauseBackGroundEnd - PauseBackGround
.copy:
  ld a,[de]
  inc de
  ld [hl],a
  inc hl
  dec bc
  ld a,b
  or c
  jr nz, .copy
  ret


CopyBgTileDataToVRAM:
  ld de, Background
  ld hl, _SCRN0
  ld bc, BackgroundEnd - Background
.copy:
  ld a,[de]
  inc de
  ld [hl],a
  inc hl
  dec bc
  ld a,b
  or c
  jr nz, .copy
  ret 

 
CopyChoseBgTileDataToVRAM:
  ld de, ChoseBackGround
  ld hl, _SCRN0
  ld bc, ChoseBackGroundEnd - ChoseBackGround
.copy:
  ld a,[de]
  inc de
  ld [hl],a
  inc hl
  dec bc
  ld a,b
  or c
  jr nz, .copy
  ret

CopyBgWinLoopDataToVRAM1:
  ld de, WinBackground
  ld hl, _SCRN0
  ld bc, WinBackgroundEnd - WinBackground
.copy:
  ld a,[de]
  inc de
  ld [hl],a
  inc hl
  dec bc
  ld a,b
  or c
  jr nz, .copy
  ret 

  
CopyBgMainLoopDataToVRAM:
; Input:  de: Background Matrix Start
;         bc: Background Matrix End - Background Matrix Start
;
  ld hl, _SCRN0
.copy:
  ld a,[de]
  inc de
  ld [hl],a
  inc hl
  dec bc
  ld a,b
  or c
  jr nz, .copy
  ret


IfTitlePressA:
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToChooseLoopY
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToInsturctionsY
  ret

IfInstructionsPressA:
  ld hl, current
  bit 2, [hl]
  call nz, IfInstructionsJumpToTitleY
  ret

IfPausePressA:
  ld hl, current
  bit 2, [hl]
  call nz, IfPauseJumpToChoseY
  ld hl, current
  bit 2, [hl]
  call nz, IfPauseJumpToTitleY
  ret

IfChosePressA:
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToPauseLoopY
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToGame1Y
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToGame2Y
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToGame3Y
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToGame4Y
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToGame5Y
  ld hl, current
  bit 2, [hl]
  call nz, IfJumpToGame6Y
  ret

IfWinPressA:
  ld hl, current
  bit 2, [hl]
  call nz, IfWinJumpToPauseY
  ret

IfGamePressA:
  ld hl, current
  bit 1, [hl]
  call nz, JumpToPause
  ret

IfGame1PressEnter:
  ld hl, current
  bit 3, [hl]
  jp nz, level1_MainLoop
  ret

IfGame2PressEnter:
  ld hl, current
  bit 3, [hl]
  jp nz, level2_MainLoop
  ret

IfGame3PressEnter:
  ld hl, current
  bit 3, [hl]
  jp nz, level3_MainLoop
  ret  

IfGame4PressEnter:
  ld hl, current
  bit 3, [hl]
  jp nz, level4_MainLoop
  ret

IfGame5PressEnter:
  ld hl, current
  bit 3, [hl]
  jp nz, level5_MainLoop
  ret

IfGame6PressEnter:
  ld hl, current
  bit 3, [hl]
  jp nz, level6_MainLoop
  ret

IfJumpToPauseLoopY:
  ld hl, Arr
  ld a, [hl]
  cp 112
  call z, IfJumpToPauseLoopX
  ret


IfJumpToChooseLoopY:
  ld hl, Arr
  ld a, [hl]
  cp 112
  call z, IfJumpToChooseLoopX
  ret

IfJumpToInsturctionsY:
  ld hl, Arr
  ld a, [hl]
  cp 80
  call z, IfJumpToInsturctionsX
  ret

IfInstructionsJumpToTitleY:
  ld hl, Arr
  ld a, [hl]
  cp 144
  call z, IfInstructionsJumpToTitleX
  ret

IfPauseJumpToChoseY:
  ld hl, Arr
  ld a, [hl]
  cp 144
  call z, IfPauseJumpToChoseX
  ret

IfPauseJumpToTitleY:
  ld hl, Arr
  ld a, [hl]
  cp 80
  call z, IfPauseJumpToTitleX
  ret

IfJumpToGame1Y:
  ld hl, Arr
  ld a, [hl]
  cp 32
  call z, IfJumpToGame1X
  ret

IfJumpToGame2Y:
  ld hl, Arr
  ld a, [hl]
  cp 32
  call z, IfJumpToGame2X
  ret

IfJumpToGame3Y:
  ld hl, Arr
  ld a, [hl]
  cp 32
  call z, IfJumpToGame3X
  ret

IfJumpToGame4Y:
  ld hl, Arr
  ld a, [hl]
  cp 32
  call z, IfJumpToGame4X
  ret

IfJumpToGame5Y:
  ld hl, Arr
  ld a, [hl]
  cp 80
  call z, IfJumpToGame5X
  ret

IfJumpToGame6Y:
  ld hl, Arr
  ld a, [hl]
  cp 80
  call z, IfJumpToGame6X
  ret

IfWinJumpToPauseY:
  ld hl, Arr
  ld a, [hl]
  cp 112
  call z, IfWinJumpToPauseX
  ret

IfJumpToPauseLoopX:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 40
  call z, JumpToPause
  cp 56
  call z, JumpToPause
  cp 72
  call z, JumpToPause
  cp 88
  call z, JumpToPause
  cp 104
  call z, JumpToPause
  ret


IfJumpToChooseLoopX:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 40
  call z, JumpToChooseLoop
  cp 56
  call z, JumpToChooseLoop
  cp 72
  call z, JumpToChooseLoop
  cp 88
  call z, JumpToChooseLoop
  cp 104
  call z, JumpToChooseLoop
  ret

IfInstructionsJumpToTitleX:
  ld hl, Arr
  inc hl
  ld a,[hl]
  cp 8
  call z, JumpToTitle
  cp 24
  call z, JumpToTitle
  cp 40
  call z, JumpToTitle
  cp 56
  call z, JumpToTitle
  ret

IfJumpToInsturctionsX:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 40
  call z, JumpToInsturctions
  cp 56
  call z, JumpToInsturctions
  cp 72
  call z, JumpToInsturctions
  cp 88
  call z, JumpToInsturctions
  cp 104
  call z, JumpToInsturctions
  cp 120
  call z, JumpToInsturctions
  ret

IfPauseJumpToChoseX:
  ld hl, Arr
  inc hl
  ld a,[hl]
  cp 8
  call z, JumpToChose
  cp 24
  call z, JumpToChose
  cp 40
  call z, JumpToChose
  cp 56
  call z, JumpToChose
  cp 72
  call z, JumpToChose
  ret

IfPauseJumpToTitleX:
  ld hl, Arr
  inc hl
  ld a,[hl]
  cp 8
  call z, JumpToTitle
  cp 24
  call z, JumpToTitle
  cp 40
  call z, JumpToTitle
  cp 56
  call z, JumpToTitle
  cp 72
  call z, JumpToTitle
  ret

IfJumpToGame1X:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 24
  call z, JumpToGame1
  ret

IfJumpToGame2X:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 56
  call z, JumpToGame2
  ret
  
IfJumpToGame3X:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 88
  call z, JumpToGame3
  ret

IfJumpToGame4X:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 120
  call z, JumpToGame4
  ret
  
IfJumpToGame5X:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 40
  call z, JumpToGame5
  ret

IfJumpToGame6X:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 104
  call z, JumpToGame6
  ret

IfWinJumpToPauseX:
  ld hl, Arr
  inc hl
  ld a, [hl]
  cp 56
  call z, JumpToPause
  cp 72
  call z, JumpToPause
  cp 88
  call z, JumpToPause
  cp 104
  call z, JumpToPause
  ret


JumpToChooseLoop:
  ld a, CHOOSESTATE
  ld hl, state
  ld [hl], a
  call jumploop
  ret

JumpToPause:
  ld a, PAUSESTATE
  ld hl, state
  ld [hl], a
  call jumploop
  ret


JumpToInsturctions:
  ld a, INSTRUCTIONSTATE
  ld hl, state
  ld [hl], a
  call jumploop
  ret

JumpToChose:
  ld a, CHOOSESTATE
  ld hl, state
  ld [hl], a
  call jumploop
  ret

JumpToTitle:
  ld a, TITLESTATE
  ld hl, state
  ld [hl], a
  call jumploop
  ret

IfGameJumpToWin:
	ld a, [BoxCount]
	ld b, a
  ld a, [score]
  cp a, b
  ret nz
  ld a, WINSTATE          ; state for win
	ld [state], a
  jr jumploop


jumploop:
  ld hl, state
  ld a, [hl]
  ld hl, state_table
  ld e, a             ; Use state as the index
  ld d, 0
  add hl, de          ; Add the index to HL
  add hl, de          ; Multiply index by 2 (2 bytes per address)
  ld a, [hl+]         ; Load low byte of the address
  ld h, [hl]          ; Load high byte of the address
  ld l, a             ; Complete the full address
  jp hl               ; Jump to the state's handler
  ret

JumpToGame1:
  ld a, STATE_GAME1
  ld hl, state
  ld [hl], a
  call jumploop
  ret

JumpToGame2:
  ld a, STATE_GAME2
  ld hl, state
  ld [hl], a
  call jumploop
  ret

JumpToGame3:
  ld a, STATE_GAME3
  ld hl, state
  ld [hl], a
  call jumploop
  ret  

JumpToGame4:
  ld a, STATE_GAME4
  ld hl, state
  ld [hl], a
  call jumploop
  ret

JumpToGame5:
  ld a, STATE_GAME5
  ld hl, state
  ld [hl], a
  call jumploop
  ret

JumpToGame6:
  ld a, STATE_GAME6
  ld hl, state
  ld [hl], a
  call jumploop
  ret

state_table:
  dw Title_Loop          ; state 0
  dw Chose_Loop          ; state 1
  dw Win_MainLoop        ; state 2
  dw Pause_Loop          ; state 3
  dw Instructions_Loop   ; state 4
  dw level1_MainLoop     ; state 5
  dw level2_MainLoop     ; state 6
  dw level3_MainLoop     ; state 7
  dw level4_MainLoop     ; state 8
  dw level5_MainLoop     ; state 9
  dw level6_MainLoop     ; state 10


CopyCoordToShadowOAM_level:
  ld hl,ShadowOAM
  ld de, Coord
  push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl

; first copy character's coordinates
  push af
  ld a,     [de]
  ld b,     a
  ld [hl+], a
  inc       e
  ld a,     [de]
  ld [hl+], a
  inc       e
  ld [hl],  0  ; tile 0
  inc       hl
  inc       hl   ;;
  ld [hl],  b
  inc       hl
  add a,    8
  ld [hl+], a
  sub a,    8
  ld [hl],  1  ; tile 1
  inc       hl
  inc       hl   ;;
  ld c,     a
  ld a,     b
  add a,    8
  ld [hl+], a
   ;here don't need sub
  ld b,     a
  ld a,     c
  ld [hl+], a
  ld [hl],  2  ; tile 2
  inc       hl
  inc       hl   ;;
  ld [hl],  b
  inc       hl
  add a,    8
  ld [hl+], a
  ld [hl],  3  ; tile 3
  inc       hl
  inc       hl   ;;
  pop af
.update_shadowOAM:
  push af
  ld a,     [de]
  ld b,     a
  ld [hl+], a
  inc       e
  ld a,     [de]
  ld [hl+], a
  inc       e
  ld [hl],  9  ; tile 0
  inc       hl
  inc       hl   ;;
  ld [hl],  b
  inc       hl
  add a,    8
  ld [hl+], a
  sub a,    8
  ld [hl],  10  ; tile 1
  inc       hl
  inc       hl   ;;
  ld c,     a
  ld a,     b
  add a,    8
  ld [hl+], a
   ;here don't need sub
  ld b,     a
  ld a,     c
  ld [hl+], a
  ld [hl],  11  ; tile 2
  inc       hl
  inc       hl   ;;
  ld [hl],  b
  inc       hl
  add a,    8
  ld [hl+], a
  ld [hl],  12  ; tile 3
  inc       hl
  inc       hl   ;;
  pop af
  dec a
  jr nz, .update_shadowOAM
  ret


CopyShadowOAMtoOAM:
	ld hl, ShadowOAM
	ld de, _OAMRAM
	ld b, 40

.loop:
	ld a,[hl+]
	ld [de],a
	inc e
	ld a,[hl+]
	ld [de],a
	inc e
	ld a,[hl+]
	ld [de],a
	inc e
	ld a,[hl+]
	ld [de],a
	inc e
	dec b
	jr nz, .loop
	ret



;
; Main algorithms for pushing and moving
;
;##############################################################################
;==============================================================================
;##############################################################################

MayBeRightMoveBox:
	ld hl, current
	bit 4, [hl]
	ret    z
	call   IfRightExistWall 
	or     a
	ret    nz
	call   ifExistRightBoxes 
	or     a
	jp z,  RightMove 
	call   ifExistBoxInRightBox 
	or     a
	ret    nz
	call   ifExistRightBoxes ;ld hl to box position 
	call   ifExistWallInRightBoxes 
	or     a
	ret    nz
	call   ifExistRightBoxes ;ld hl to box position

	ld b,  16
.rightMoveBoxLoop:
	inc    [hl]
	dec    b
	jp nz, .rightMoveBoxLoop
	ld hl, BoxesMovingCount
	inc    [hl]
                                ;
	call   ifBoxRightMoveInPlace  ; (here we are sure that a box was found) check if this box move to a point
RightMove:
	call   GoRight
	ld hl, CharaMovingCount
	inc    [hl]
	ret


ifBoxRightMoveInPlace:
; When a box moves, check if this box place at the "point".
;
; Input:  a: index of the box (makesure that a is non-zero, 1~[BoxCount])
;
  call getBoxBackgroundAddress
                   ; now we get the background address of the box (hl stores it)
  ld  d, h                   ;
  ld  e, l                   ; hold hl in de, to be updated
  ld  a, [hl+]        ; load the low byte
  ld  h, [hl]         ; load the high byte
  ld  l, a            ; Now, hl is the background address of the box position
  push de

  ld a,  [BoxCount]
  ld b,  a
  ld de, PointsBackgroundAddress
  call checkPlace
  inc b
  dec b
  call nz, UpdateReappearPointAddress

  pop  de
  inc hl                ;
  inc hl                ; move right by 2 tiles
                   ; now hl is the new address of the box
  ld  a,    l                ;
  ld  [de], a                ;
  inc de                     ;
  ld  a,    h                ;
  ld  [de], a                ; Update the address of this box
  
  ld a,  [BoxCount]
  ld b,  a
  ld de, PointsBackgroundAddress
  call checkPlace
  inc b
  dec b
  ret z
  
  ld de, AddressForPointToDisappear    ; After checkPlace matched, we makesure that hl, the new
  ld a, l                              ; address of box, is also the address of a point to disappear.
  ld [de], a                           ; stores the low byte
  inc de                               ;
  ld a, h                              ;
  ld [de], a                           ; stores the high byte
  ld a, [score]   ;
  inc a           ;
  ld [score], a   ; increment score if b is + (matched)
  ret

getBoxBackgroundAddress:
; Input:   a: index of the box
; Output:  hl: stores background address of the box
;
  ld hl, BoxesBackgroundAddress
  dec hl
  dec hl                        ; start from BoxesBackgroundAddress-2
.find:
  inc hl
  inc hl
  dec a
  jr nz, .find
  ld a, [hl+]
  ld a, [hl]
  dec hl
  
  ret


checkPlace:
; Check if a box is at some point
;
; Input:  hl: the address of box in background
;         b:  BoxCount (= PointsCount)
;         de: PointsBackgroundAddress
;
; Output:  b: 0 if no matched, positive if matched
;
  ld a, [de]         ; compare the low byte
  inc de
  cp a, l
  jr nz, continue_checkPlace
  ld a, [de]         ; compare the high byte
  cp a, h
  jr z, match
continue_checkPlace:
  inc  de
  dec  b
  jr nz, checkPlace
match:
  ret

UpdateDisappearPointAddress:
;
;
; Input:  hl: new address of the box (after moving)
;
	ld de, AddressForPointToDisappear    ; After checkPlace matched, we makesure that hl, the new
  ld a, l                              ; address of box, is also the address of a point to disappear.
  ld [de], a                           ; stores the low byte
  inc de                               ;
  ld a, h                              ;
  ld [de], a                           ; stores the high byte
  ld a, [score]   ;
  inc a           ;
  ld [score], a   ; increment score
  ret

UpdateReappearPointAddress:
;
;
; Input:  hl: old address of the box (before moving)
;
	ld de, AddressForPointToReappear
	ld a, l
	ld [de], a
	inc de
	ld a, h
	ld [de], a
	ld a, [score]   ;
	dec a           ;
	ld [score], a   ; decrement score
	ret


MayBeLeftMoveBox:
	ld hl, current
	bit 5, [hl]
	ret    z 
	call   IfLeftExistWall 
	or     a
	ret    nz
	call   ifExistLeftBoxes 
	or     a
	jp z,  leftMove  
	call   ifExistBoxInLefttBox 
	or     a
	ret    nz
	call   ifExistLeftBoxes ;ld hl to box position 
	call   ifExistWallInLeftBoxes 
	or     a
	ret    nz
	call   ifExistLeftBoxes ;ld hl to box position
	
	ld b,  16
.leftMoveBoxLoop :
	dec    [hl]
	dec    b
	jp nz, .leftMoveBoxLoop
	ld hl, BoxesMovingCount
	inc    [hl]
	
	call   ifBoxLeftMoveInPlace
leftMove:
	call   GoLeft
	ld hl, CharaMovingCount
	inc    [hl]
	ret


ifBoxLeftMoveInPlace:
; When a box moves, check if this box place at the "point".
;
; Input:  a: index of the box (makesure that a is non-zero, 1~[BoxCount])
;
  call getBoxBackgroundAddress
                   ; now we get the background address of the box (in hl)
  ld  d, h                   ;
  ld  e, l                   ; hold hl in de, to be updated
  ld  a, [hl+]        ; load the low byte
  ld  h, [hl]         ; load the high byte
  ld  l, a            ; Now, hl is the background address of the box position
  push de

  ld a,  [BoxCount]
  ld b,  a
  ld de, PointsBackgroundAddress
  call checkPlace
  inc b
  dec b
  call nz, UpdateReappearPointAddress

  pop  de
  dec hl                  ;
  dec hl                  ; move left by 2 tiles
                   ; now hl is the new address of the box
  ld  a,    l                ;
  ld  [de], a                ;
  inc de                     ;
  ld  a,    h                ;
  ld  [de], a                ; Update the address of this box
  
  ld a,  [BoxCount]
  ld b,  a
  ld de, PointsBackgroundAddress
  call checkPlace
  inc b
  dec b
  ret z
  
  ld de, AddressForPointToDisappear    ; After checkPlace matched, we makesure that hl, the new
  ld a, l                              ; address of box, is also the address of a point to disappear.
  ld [de], a                           ; stores the low byte
  inc de                               ;
  ld a, h                              ;
  ld [de], a                           ; stores the high byte
  ld a, [score]   ;
  inc a           ;
  ld [score], a   ; increment score if b is + (matched)
  ret



MayBeUpMoveBox:
	ld hl, current
	bit 6, [hl]
	ret    z
	call   IfUpExistWall 
	or     a
	ret    nz
	call   ifExistUpBoxes 
	or     a
	jp z,  UpMove  
	call   ifExistBoxInUpBox 
	or     a
	ret    nz
	call   ifExistUpBoxes ;ld hl to box position 
  call   ifExistWallInUpBoxes 
	or     a
	ret    nz
	call   ifExistUpBoxes ;ld hl to box position
	
	ld b,  16
	dec    hl
.UpMoveBoxLoop :
	dec    [hl]
	dec    b
	jp nz, .UpMoveBoxLoop
	ld hl, BoxesMovingCount
	inc    [hl]

  call   ifBoxUpMoveInPlace
UpMove:
	call   GoUp
	ld hl, CharaMovingCount
	inc    [hl]
	ret


ifBoxUpMoveInPlace:
; When a box moves, check if this box place at the "point".
;
; Input:  a: index of the box (makesure that a is non-zero, 1~[BoxCount])
;
  call getBoxBackgroundAddress
                   ; now we get the background address of the box (in hl)
  ld  d, h                   ;
  ld  e, l                   ; hold hl in de, to be updated
  ld  a, [hl+]        ; load the low byte
  ld  h, [hl]         ; load the high byte
  ld  l, a            ; Now, hl is the background address of the box position
	push de

  ld a,  [BoxCount]
  ld b,  a
  ld de, PointsBackgroundAddress
  call checkPlace
  inc b
  dec b
  call nz, UpdateReappearPointAddress

  pop  de  
  ld  bc, MAXNUMBER-64   ; add 64's complement is equivalent to sub 64
  add hl, bc             ; move up by 2 tiles (64 = 2*32)
                   ; now hl is the new address of the box
  ld  a,    l                ;
  ld  [de], a                ;
  inc de                     ;
  ld  a,    h                ;
  ld  [de], a                ; Update the address of this box
  
  ld a,  [BoxCount]
  ld b,  a
  ld de, PointsBackgroundAddress
  call checkPlace
  inc b
  dec b
  ret z
  
  ld de, AddressForPointToDisappear    ; After checkPlace matched, we makesure that hl, the new
  ld a, l                              ; address of box, is also the address of a point to disappear.
  ld [de], a                           ; stores the low byte
  inc de                               ;
  ld a, h                              ;
  ld [de], a                           ; stores the high byte
  ld a, [score]   ;
  inc a           ;
  ld [score], a   ; increment score if b is + (matched)
  ret


MayBeDownMoveBox:
	ld hl, current
	bit 7, [hl]
	ret    z
  call   IfDownExistWall 
	or     a
	ret    nz
	call   ifExistDownBoxes 
	or     a
	jp z,  DownMove  
	call   ifExistBoxInDownBox 
	or     a
	ret    nz
  call   ifExistDownBoxes ;ld hl to box position 
	call   ifExistWallInDownBoxes 
	or     a
	ret    nz
	call   ifExistDownBoxes ;ld hl to box position
	
	ld b,  16
	dec    hl
.DownMoveBoxLoop :
	inc    [hl]
	dec    b
	jp nz, .DownMoveBoxLoop
	ld hl, BoxesMovingCount
	inc    [hl]

  call   ifBoxDownMoveInPlace
DownMove:
	call   GoDown
	ld hl, CharaMovingCount
	inc    [hl]
	ret


ifBoxDownMoveInPlace:
; When a box moves, check if this box place at the "point".
;
; Input:  a: index of the box (makesure that a is non-zero, 1~[BoxCount])
;
  call getBoxBackgroundAddress
                   ; now we get the background address of the box (in hl)
  ld  d, h                   ;
  ld  e, l                   ; hold hl in de, to be updated
  ld  a, [hl+]        ; load the low byte
  ld  h, [hl]         ; load the high byte
  ld  l, a            ; Now, hl is the background address of the box position
  push de

  ld a,  [BoxCount]
  ld b,  a
  ld de, PointsBackgroundAddress
  call checkPlace
  inc b
  dec b
  call nz, UpdateReappearPointAddress

  pop  de
	ld  b, 0               ;
  ld  c, 64              ;
  add hl, bc             ; move down by 2 tiles (64 = 2*32)
                   ; now hl is the new address of the box
  ld  a,    l                ;
  ld  [de], a                ;
  inc de                     ;
  ld  a,    h                ;
  ld  [de], a                ; Update the address of this box
  
  ld a,  [BoxCount]
  ld b,  a
  ld de, PointsBackgroundAddress
  call checkPlace
  inc b
  dec b
  ret z
  
  ld de, AddressForPointToDisappear    ; After checkPlace matched, we makesure that hl, the new
  ld a, l                              ; address of box, is also the address of a point to disappear.
  ld [de], a                           ; stores the low byte
  inc de                               ;
  ld a, h                              ;
  ld [de], a                           ; stores the high byte
  ld a, [score]   ;
  inc a           ;
  ld [score], a   ; increment score if b is + (matched)
  ret


IfRightExistWall:
	ld  hl, Coord
	ld  d,  [hl];get Y0 coord of character
	inc hl
	ld  e,  [hl];get X0 coord of character
	ld  a,  8
	add d
	ld  d,  a;get Y0 + 8 of character
	ld  a,  16;
	add e
	ld  e,  a;get X0 +  16 of character
	ld  hl, WallAddressLength;get wall address length
	ld  a,  [hl]
	ld  hl, WallCoord
	dec hl
rightWallLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of wall
	inc hl  
	ld  c,  [hl];get X coord of wall
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0 + 8 in temp
	cp  [hl];if Y0 + 8 == Y ?
	pop hl
	jp nz, nextWallright 
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+16 in [hl]
	cp  [hl];if X0 + 16 == X ?
	pop hl
	jp nz, nextWallright 
	pop af
endWallright:
	ret
nextWallright:
	pop af
	dec a
	jp nz, rightWallLoop 
	jp endWallright


ifExistRightBoxes:
	ld  hl,  Coord
	ld  d,  [hl];get Y0 coord of character
	inc hl
	ld  e,  [hl];get X0 coord of character
	ld  a,  8
	add d
	ld  d,  a;get Y0 + 8 of character
	ld  a,  16;??????
	add e
	ld  e,  a;get X0 +  16 of character
	push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl
rightBoxLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of box
	ld  a,  8
	add a,  b
	ld  b,  a;get Y + 8 of box
	inc hl  
	ld  c,  [hl];get X coord of box
	push hl
	ld  hl, temp
	ld  a,  b;store Y+8 in a
	ld  [hl], d;store Y0+8 in temp
	cp  [hl];if Y0 + 8 == Y + 8 ?
	pop hl
	jp nz, nextright 
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+ 16 in [hl]
	cp  [hl];if X0 + 16 == X ?
	pop hl
	jp nz, nextright 
	pop af
endright:
	ret
nextright:
	pop af
	dec a
	jp nz, rightBoxLoop 
	jp endright 

ifExistBoxInRightBox:
	dec hl
	ld  d,  [hl];get Y0 coord of box
	inc hl
	ld  e,  [hl];get X0 coord of box
	ld  a,  8
	add d
	ld  d,  a;get Y0 + 8 of box
	ld  a,  16;??????
	add e
	ld  e,  a;get X0 + 16 of box
	ld  hl,  Coord
	inc hl
	push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl
.rightBoxLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of another box
	ld  a,  8
	add a,  b
	ld  b,  a;get Y + 8 of another box
	inc hl  
	ld  c,  [hl];get X coord of another box
	push hl
	ld  hl, temp
	ld  a,  b;store Y+8 in a
	ld  [hl], d;store Y0+8 in temp
	cp  [hl];if Y0 + 8 == Y + 8 ?
	pop hl
	jp nz, .nextright 
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+16 in [hl]
	cp  [hl];if X0 + 16 == X ?
	pop hl
	jp nz, .nextright 
	pop af
.endright:
	ret
.nextright:
	pop af
	dec a
	jp nz, .rightBoxLoop 
	jp .endright 


ifExistWallInRightBoxes:
	dec hl
	ld  d,  [hl];get Y0 coord of box
	inc hl
	ld  e,  [hl];get X0 coord of box
	ld  a,  8
	add d
	ld  d,  a;get Y0 + 8 of box
	ld  a,  16;
	add e
	ld  e,  a;get X0 + 16 of box
	ld  hl, WallAddressLength;get wall address length
	ld  a,  [hl]
	ld  hl, WallCoord
	dec hl
.rightWallLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of wall
	inc hl  
	ld  c,  [hl];get X coord of wall
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0+8 in temp
	cp  [hl];if Y0 + 8 == Y  ?
	pop hl
	jp nz, .nextWallright 
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+ 16 in [hl]
	cp  [hl];if X0 +  16 == X ?
	pop hl
	jp nz, .nextWallright 
	pop af
.endWallright:
	ret
.nextWallright:
	pop af
	dec a
	jp nz, .rightWallLoop
	jp .endWallright
	

IfLeftExistWall:
	ld  hl, Coord
	ld  d,  [hl];get Y0 coord of character
	inc hl
	ld  e,  [hl];get X0 coord of character
	ld  a,  8
	add d
	ld  d,  a;get Y0 + 8 of character
  ld  hl, WallAddressLength;get wall address length
	ld  a,  [hl]
	ld  hl, WallCoord
	dec hl
LeftWallLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of wall
	inc hl  
	ld  c,  [hl];get X coord of wall
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0 + 8 in temp
	cp  [hl];if Y0 + 8 == Y ?
	pop hl
	jp nz, nextWallLeft
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+16 in [hl]
	cp  [hl];if X0 == X ?
	pop hl
	jp nz, nextWallLeft
	pop af
endWallLeft:
	ret
nextWallLeft:
	pop af
	dec a
	jp nz, LeftWallLoop
	jp endWallLeft
	


ifExistLeftBoxes:
	ld hl,  Coord
	ld  d,  [hl];get Y0 coord of character
	inc hl
	ld  e,  [hl];get X0 coord of character
	ld  a,  8
	add a,  d
	ld  d,  a;get Y0 + 8 of character
	push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl
leftBoxLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of box
	ld  a,  8
	add a,  b
	ld  b,  a;get Y + 8 of box
	inc hl
	ld  c,  [hl];get X coord of box
	ld  a,  16;??????????
	add a,  c
	ld  c,  a;get X + 16 coord of box
	push hl
	ld  hl, temp
	ld  a,  b;store Y+8 in a
	ld  [hl], d;store Y0+8 in temp
	cp  [hl];if Y0 + 8 == Y + 8 ?
	pop hl
	jp nz, nextleft
	push hl
	ld hl,  temp
	ld  a,  c;store X + 16 in a
	ld  [hl], e;store X0 in [hl]
	cp  [hl];if X0 == X+16 ?
	pop hl
	jp nz, nextleft
	pop af
endleft:
	ret
nextleft:
	pop af
	dec a
	jp nz, leftBoxLoop
	jp endleft


ifExistBoxInLefttBox:
	dec hl
	ld  d,  [hl];get Y0 coord of box
	inc hl
	ld  e,  [hl];get X0 coord of box
	ld  a,  8
	add d
	ld  d,  a;get Y0 + 8 of box
	ld  hl,  Coord
	inc hl
	push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl
.LefttBoxLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of another box
	ld  a,  8
	add a,  b
	ld  b,  a;get Y + 8 of another box
	inc hl  
	ld  c,  [hl];get X coord of another box
	ld  a,  16
	add a,  c
	ld  c,  a;get X + 16 coord of another box
	push hl
	ld  hl, temp
	ld  a,  b;store Y+8 in a
	ld  [hl], d;store Y0+8 in temp
	cp  [hl];if Y0 + 8 == Y + 8 ?
	pop hl
	jp nz, .nextLeft
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+16 in [hl]
	cp  [hl];if X + 16 == X0 ?
	pop hl
	jp nz, .nextLeft
pop af
.endLeft:
	ret
.nextLeft:
	pop af
	dec a
	jp nz, .LefttBoxLoop
	jp .endLeft


ifExistWallInLeftBoxes:
	dec hl
	ld  d,  [hl];get Y0 coord of box
	inc hl
	ld  e,  [hl];get X0 coord of box
	ld  a,  8
	add d
	ld  d,  a;get Y0 + 8 of box
	ld  hl, WallAddressLength;get wall address length
	ld  a,  [hl]
	ld  hl, WallCoord
	dec hl
.LeftWallLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of wall
	inc hl  
	ld  c,  [hl];get X coord of wall
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0+8 in temp
	cp  [hl];if Y0 + 8 == Y  ?
	pop hl
	jp nz, .nextWallLeft
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0 in [hl]
	cp  [hl];if X0  == X ?
	pop hl
	jp nz, .nextWallLeft
	pop af
.endWallLeft:
	ret
.nextWallLeft:
	pop af
	dec a
	jp nz, .LeftWallLoop
	jp .endWallLeft

IfUpExistWall:
	ld  hl, Coord
	ld  d,  [hl];get Y0 coord of character
	inc hl
	ld  e,  [hl];get X0 coord of character
	ld  a,  8
	add e
	ld  e,  a;get X0 + 8 of character
	ld  hl, WallAddressLength;get wall address length
	ld  a,  [hl]
	ld  hl, WallCoord
	dec hl
UpWallLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of wall
	inc hl  
	ld  c,  [hl];get X coord of wall
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0 in temp
	cp  [hl];if Y0 == Y ?
	pop hl
	jp nz, nextWallUp
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+8 in [hl]
	cp  [hl];if X0 + 8 == X ?
	pop hl
	jp nz, nextWallUp
	pop af
endWallUp:
	ret
nextWallUp:
	pop af
	dec a
	jp nz, UpWallLoop
	jp endWallUp


ifExistUpBoxes:
	ld hl,  Coord
	ld  d,  [hl];get Y0 coord of character
	inc hl
	ld  e,  [hl];get X0 coord of character
	ld  a,  8
	add a,  e
	ld  e,  a;get X0 + 8 of character
	push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl
UpBoxLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of box
	ld  a,  16;??????
	add a,  b
	ld  b,  a;get Y + 16 of box
	inc hl
	ld  c,  [hl];get X coord of box
	ld  a,  8
	add a,  c
	ld  c,  a;get X + 8 coord of box
	push hl
	ld  hl, temp
	ld  a,  b;store Y+16 in a
	ld  [hl], d;store Y0 in temp
	cp  [hl];if Y0 == Y + 16 ?
	pop hl
	jp nz, nextup
	push hl
	ld hl,  temp
	ld  a,  c;store X + 8in a
	ld  [hl], e;store X0 + 8 in [hl]
	cp  [hl];if X0+8 == X+8 ?
	pop hl
	jp nz, nextup
	pop af
endup:
	ret
nextup:
	pop af
	dec a
	jp nz, UpBoxLoop
	jp endup


ifExistBoxInUpBox:
	dec hl
	ld  d,  [hl];get Y0 coord of box
	inc hl
	ld  e,  [hl];get X0 coord of box
	ld  a,  8
	add e
	ld  e,  a;get X0 + 8 of box
	ld  hl,  Coord
	inc hl
	push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl
.UpBoxLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of another box
	ld  a,  16
	add a,  b
	ld  b,  a;get Y + 16 of another box
	inc hl  
	ld  c,  [hl];get X coord of another box
	ld  a,  8
	add a,  c
	ld  c,  a;get X + 8 coord of another box
	push hl
	ld  hl, temp
	ld  a,  b;store Y+16 in a
	ld  [hl], d;store Y in temp
	cp  [hl];if Y0 == Y + 16 ?
	pop hl
	jp nz, .nextUp
	push hl
	ld hl,  temp
	ld  a,  c;store X+8 in a
	ld  [hl], e;store X0+8 in [hl]
	cp  [hl];if X + 8 == X0 + 8 ?
	pop hl
	jp nz, .nextUp
	pop af
.endUp:
	ret
.nextUp:
	pop af
	dec a
	jp nz, .UpBoxLoop
	jp .endUp


ifExistWallInUpBoxes:
	dec hl
	ld  d,  [hl];get Y0 coord of box
	inc hl
	ld  e,  [hl];get X0 coord of box
	ld  a,  8
	add e
	ld  e,  a;get X0 + 8 of box
	ld  hl, WallAddressLength;get wall address length
	ld  a,  [hl]
	ld  hl, WallCoord
	dec hl
.UpWallLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of wall
	inc hl  
	ld  c,  [hl];get X coord of wall
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0 in temp
	cp  [hl];if Y0 == Y  ?
	pop hl
	jp nz, .nextWallUp
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0 + 8 in [hl]
	cp  [hl];if X0 + 8  == X ?
	pop hl
	jp nz, .nextWallUp
	pop af
.endWallUp:
	ret
.nextWallUp:
	pop af
	dec a
	jp nz, .UpWallLoop
	jp .endWallUp



IfDownExistWall:
	ld  hl, Coord
	ld  d,  [hl];get Y0 coord of character
	inc hl
	ld  e,  [hl];get X0 coord of character
	ld  a,  8
	add e
	ld  e,  a;get X0 + 8 of character
	ld  a,  16
	add d
	ld  d,  a;get Y0 + 16 of character
	ld  hl, WallAddressLength;get wall address length
	ld  a,  [hl]
	ld  hl, WallCoord
	dec hl
DownWallLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of wall
	inc hl  
	ld  c,  [hl];get X coord of wall
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0 in temp
	cp  [hl];if Y0 == Y ?
	pop hl
	jp nz, nextWallDown
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+8 in [hl]
	cp  [hl];if X0 + 8 == X ?
	pop hl
	jp nz, nextWallDown
	pop af
endWallDown:
	ret
nextWallDown:
	pop af
	dec a
	jp nz, DownWallLoop
	jp endWallDown

ifExistDownBoxes:
	ld hl,  Coord
	ld  d,  [hl];get Y0 coord of character
	ld  a,  16;????? 0 or 16 ?????
	add a,  d
	ld  d,  a;get Y0 + 16 of character
	inc hl
	ld  e,  [hl];get X0 coord of character
	ld  a,  8
	add a,  e
	ld  e,  a;get X0 + 8 of character
	push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl
DownBoxLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of box
	inc hl
	ld  c,  [hl];get X coord of box
	ld  a,  8
	add a,  c
	ld  c,  a;get X + 8 coord of box
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0 + 16 in temp
	cp  [hl];if Y == Y0 + 16 ?
	pop hl
	jp nz, nextdown
	push hl
	ld hl,  temp
	ld  a,  c;store X + 8in a
	ld  [hl], e;store X0 + 8 in [hl]
	cp  [hl];if X0+8 == X+8 ?
	pop hl
	jp nz, nextdown
	pop af
enddown:
	ret
nextdown:
	pop af
	dec a
	jp nz, DownBoxLoop
	jp enddown



ifExistBoxInDownBox:
	dec hl
	ld  d,  [hl];get Y0 coord of box
	inc hl
	ld  e,  [hl];get X0 coord of box
	ld  a,  8
	add e
	ld  e,  a;get X0 + 8 of box
	ld  a,  16
	add d
	ld  d,  a;get Y0 + 16 of box
	ld  hl,  Coord
	inc hl
	push hl
	ld hl,BoxCount
	ld a,[hl]
	pop hl
.DownBoxLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of another box
	inc hl  
	ld  c,  [hl];get X coord of another box
	ld  a,  8
	add a,  c
	ld  c,  a;get X + 8 coord of another box
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0 + 16 in temp
	cp  [hl];if Y == Y0 + 16 ?
	pop hl
	jp nz, .nextDown
	push hl
	ld hl,  temp
	ld  a,  c;store X+8 in a
	ld  [hl], e;store X0+8 in [hl]
	cp  [hl];if X + 8 == X0 + 8 ?
	pop hl
	jp nz, .nextDown
	pop af
.endDown:
	ret
	.nextDown:
	pop af
	dec a
	jp nz, .DownBoxLoop
	jp .endDown

ifExistWallInDownBoxes:
	dec hl
	ld  d,  [hl];get Y0 coord of box
	inc hl
	ld  e,  [hl];get X0 coord of box
	ld  a,  16
	add d
	ld  d,  a;get Y0 + 16 of box
	ld  a,  8;
	add e
	ld  e,  a;get X0 + 8 of box
	ld  hl, WallAddressLength;get wall address length
	ld  a,  [hl]
	ld  hl, WallCoord
	dec hl
.DownWallLoop:
	push af
	inc hl
	ld  b,  [hl];get Y coord of wall
	inc hl  
	ld  c,  [hl];get X coord of wall
	push hl
	ld  hl, temp
	ld  a,  b;store Y in a
	ld  [hl], d;store Y0+16 in temp
	cp  [hl];if Y0 + 16 == Y  ?
	pop hl
	jp nz, .nextWallDown
	push hl
	ld hl,  temp
	ld  a,  c;store X in a
	ld  [hl], e;store X0+8 in [hl]
	cp  [hl];if X0 + 8 == X ?
	pop hl
	jp nz, .nextWallDown
	pop af
.endWallDown:
	ret
.nextWallDown:
	pop af
	dec a
	jp nz, .DownWallLoop
	jp .endWallDown


GoLeft:
  ld hl, Coord
  inc hl
  ld a, [hl]
  sub a, 16
  ld [hl], a
  ret

GoLeftM:
  ld hl, Arr
  inc hl
  ld a, [hl]
  sub a, 16
  ld [hl], a
  ret

GoUp:
  ld hl, Coord
  ld a, [hl]
  sub a, 16
  ld [hl], a
  ret

GoUpM:
  ld hl, Arr
  ld a, [hl]
  sub a, 16
  ld [hl], a
  ret

GoRight:
	ld hl, Coord
	inc hl
	ld a, [hl]
	add a, 16
	ld [hl], a
	ret

GoRightM:
	ld hl, Arr
	inc hl
	ld a, [hl]
	add a, 16
	ld [hl], a
	ret

GoDown:
  ld hl, Coord
  ld a, [hl]
  add a, 16
  ld [hl], a
  ret
  
GoDownM:
  ld hl, Arr
  ld a, [hl]
  add a, 16
  ld [hl], a
  ret


; end of the main algorithms
;##############################################################################
;==============================================================================
;##############################################################################


WaitVBlank:
	ld a, [rLY]
	cp 144
	jr nz, WaitVBlank
	ret

;----------------------------------------------
; Algorithms used during waiting VBlank

DisappearPoint:
  ld hl, AddressForPointToDisappear
  ld a, [hl+]
  ld h, [hl]
  inc h
  dec h
  ret z
  ld l, a
  
  ld a,    81     ; the first tileId for check mark
  ld bc,   $001F  ; $001F(=31) means moving from up-right tile to low-left tile
  ld [hl+],a
  inc a
  ld [hl], a
  add hl,  bc
  inc a
  ld [hl+],a
  inc a
  ld [hl], a
  ret

ReappearPoint:
	ld hl, AddressForPointToReappear
	ld a, [hl+]
	ld h, [hl]
	inc h
	dec h
	ret z
	ld l, a
	
	ld a,    77     ; the first tileId for cross
  ld bc,   $001F  ; $001F(=31) means moving from up-right tile to low-left tile
  ld [hl+],a
  inc a
  ld [hl], a
  add hl,  bc
  inc a
  ld [hl+],a
  inc a
  ld [hl], a
	ret

ResetChangingPointsAddress:
	ld hl, AddressForPointToDisappear
  ld a,  2
  call ResetArray
  ld hl, AddressForPointToReappear
  ld a,  2
  call ResetArray
  ret

; end of algorithms
;----------------------------------------------


;##############################################
; Functions for Animation in Pause_Loop (Menu Page)

UpdateAnimation:
; Update the Animation in ShadowOAM (first Character, then Box)
;
  ld hl, ShadowOAM
  ld b, 0           ;
  ld c, 16          ;
  add hl, bc        ; skip Mouse Object
  
  ld   a,    [AnimationCount]
  push hl
  call LoadAnimation_Character_Y
  ld   b,    a     ; store the y coordinate in b
  pop  hl
  ld   [hl+],a
  ld   a,    [AnimationCount]
  push hl
  call LoadAnimation_Character_X
  ld   c,    a     ; store the x coordinate in c
  pop  hl
  ld   [hl+],a
  ld   [hl], 0     ; first tile of character
  inc  hl
  inc  hl
  ld   a,    b
  ld   [hl+],a
  ld   a,    c
  add  a,    8     ; add 8 to x coordinate
  ld   [hl+],a
  ld   [hl], 1     ; second tile of character
  inc  hl
  inc  hl
  ld   a,    b
  add  a,    8     ; add 8 to y coordinate
  ld   [hl+],a
  ld   a,    c
  ld   [hl+],a
  ld   [hl], 2     ; third tile of character
  inc  hl
  inc  hl
  ld   a,    b
  add  a,    8     ; add 8 to y coordinate
  ld   [hl+],a
  ld   a,    c
  add  a,    8     ; add 8 to x coordinate
  ld   [hl+],a
  ld   [hl], 3     ; fourth tile of character
  inc  hl
  inc  hl
  
  ld   a,    [AnimationCount]
  push hl
  call LoadAnimation_Box_Y
  ld   b,    a     ; store the y coordinate in b
  pop  hl
  ld   [hl+],a
  ld   a,    [AnimationCount]
  push hl
  call LoadAnimation_Box_X
  ld   c,    a     ; store the x coordinate in c
  pop  hl
  ld   [hl+],a
  ld   [hl], 9     ; first tile of box
  inc  hl
  inc  hl
  ld   a,    b
  ld   [hl+],a
  ld   a,    c
  add  a,    8     ; add 8 to x coordinate
  ld   [hl+],a
  ld   [hl], 10    ; second tile of box
  inc  hl
  inc  hl
  ld   a,    b
  add  a,    8     ; add 8 to y coordinate
  ld   [hl+],a
  ld   a,    c
  ld   [hl+],a
  ld   [hl], 11    ; third tile of box
  inc  hl
  inc  hl
  ld   a,    b
  add  a,    8     ; add 8 to y coordinate
  ld   [hl+],a
  ld   a,    c
  add  a,    8     ; add 8 to x coordinate
  ld   [hl+],a
  ld   [hl], 12    ; fourth tile of box
  inc  hl
  inc  hl

; fallthrough

IncAnimationCount:
; update the state of animation
;
  ; delay implementation
  ld hl, delayCounter
  dec [hl]
  ret nz
  ld [hl], DELAY
  ld a, [AnimationCount] ;
  cp CELEBRATION         ; If a >= CELEBRATION, then reduce the value of DELAY.
  call nc, speedUp       ;
  ; end of delay implementation
  
  ld a, [AnimationCount]
  inc a
  ld [AnimationCount], a
  cp ANIMATIONCYCLE         ; If a == ANIMATIONCYCLE, then the animation start a new cycle.
  call z, RestartAnimation  ;
  ret

RestartAnimation:
  ld hl, AnimationCount
  ld [hl], 0
  ret

speedUp:
  ld a, DELAY_SeedUp
  ld [delayCounter], a
  ret

LoadAnimation_Character_Y:
; Input:   a: current order of state
; Output:  a: coordinate for next state
;
  ld hl, Animation_Character_Y
  ld d, 0
  ld e, a
  add hl, de
  ld a, [hl]
  ret

LoadAnimation_Character_X:
; Input:   a: current order of state
; Output:  a: coordinate for next state
;
  ld hl, Animation_Character_X
  ld d, 0
  ld e, a
  add hl, de
  ld a, [hl]
  ret

LoadAnimation_Box_Y:
; Input:   a: current order of state
; Output:  a: coordinate for next state
;
  ld hl, Animation_Box_Y
  ld d, 0
  ld e, a
  add hl, de
  ld a, [hl]
  ret

LoadAnimation_Box_X:
; Input:   a: current order of state
; Output:  a: coordinate for next state
;
  ld hl, Animation_Box_X
  ld d, 0
  ld e, a
  add hl, de
  ld a, [hl]
  ret


; end of Functions for Animation
;##############################################


ResetOAM:
	; input: HL: location of OAM or Shadow OAM
	ld b,40*4
	ld a,0
	.loop:
	ld [hl],a
	inc hl
	dec b
	jr nz,.loop
	ret

CopyTileDataToVRAM:
	ld de, Tiles
	ld hl, _VRAM
	ld bc, TilesEnd - Tiles
	call CopyMemory
	ret

CopyMemory:
; input:
; de : source
; hl : destination
; bc : how many bytes
.copy:
  ld a,[de]
  inc de
  ld [hl],a
  inc hl
  dec bc
  ld a,b
  or c
  jr nz, .copy
  ret


CopyArray:
; Input:  hl: destination
;         de: data source
;         a:  length
  ld b, a
.copy:
  ld a,   [de]
  ld [hl+], a
  inc de
  dec b
  jr nz, .copy
  
  ret


ResetArray:
; Input:  hl: address of array
;         a:  length
  ld b, a
  ld a, 0
.reset:
	ld [hl+], a
	dec b
	jr nz, .reset
	
	ret


readKeys:
; Output:
; b : raw state:   pressing key triggers given action continuously
;                  as long as it is pressed
; c : rising edge: pressing key triggers given action only once,
;                  key must be released and pressed again
  ld    a,$20
  ldh   [rP1],a   
  ldh   a,[rP1]
  ldh   a,[rP1]
  cpl
  and   $0f         ; lower nibble has down, up, left, right
  swap	a           ; becomes high nibble
  ld	b,a
  ld    a,$10
  ldh   [rP1],a
  ldh   a,[rP1]
  ldh   a,[rP1]
  ldh   a,[rP1]
  ldh   a,[rP1]
  ldh   a,[rP1]
  ldh   a,[rP1]
  cpl
  and   $0f         ; lower nibble has start, select, B, A
  or    b
  ld    b,a

  ld    a,[previous]  ; load previous state
  xor   b	      ; result will be 0 if it's the same as current read
  and   b	      ; keep buttons that were pressed during this read only
  ld    [current],a   ; store result in "current" variable and c register
  ld    c,a
  ld    a,b           ; current state will be previous in next read
  ld    [previous],a

  ld    a,$30         ; reset rP1
  ldh   [rP1],a
  ret



SECTION "Variables", WRAM0
ShadowOAM: DS 160
Coord: DS 20
Arr: DS 40
previous:  DS 1  ; Used by readKeys
current:   DS 1  ; Used by readKeys
temp:      DS 1  ;
state:     DS 1  ;

WallAddressLength: DS 1

WallCoord:  DS 150

BoxCount:  DS 1                 ; Number of boxes. Notice that the number of boxes and points are the same.
BoxesBackgroundAddress: DS 18   ; "2 consecutive bytes" stores the background address of a box position

PointsCount: DS 1
PointsBackgroundAddress: DS 18

AddressForPointToDisappear: DS 2   ; the 2-byte address in background (reset as 0 at beginning of every iteration)
AddressForPointToReappear: DS 2    ;

score: DS 1                     ; record the number of boxes at points
CharaMovingCount: DS 1          ; record the moving times of character
BoxesMovingCount: DS 1          ; record the moving times of boxes

CounterDigit: DS 3 ; arr[0] is hunders digit but not ones ;ex : 321 steps ---- 3,2,1
CounterID: DS 3
BoxCounterDigit: DS 3
BoxCounterID: DS 3

delayCounter: DS 1
AnimationCount: DS 1
