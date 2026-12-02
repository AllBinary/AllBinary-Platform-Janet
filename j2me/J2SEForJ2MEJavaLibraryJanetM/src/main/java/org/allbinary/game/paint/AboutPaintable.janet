#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.paint

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(defn- CanvasStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/CanvasStrings" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(import ../../../../org/allbinary/graphics/paint/Paintable :as Paintable)

#J2SEForJ2ME
# Java class AboutPaintable
(var jproto nil)
(var jnew_2 nil)
(var jm_getInstance nil)
(var jm_updateMeasurement nil)
(var jm_getPaintableArrayInstance nil)
(var jm_paint nil)

    
(set jm_getInstance (fn jm_getInstance [_info _developers]
        (jnew_2 _info _developers)))
    
(set jnew_2 (fn jnew_2 [_info _developers]
    (var this (JR/constructorTable @{:jclass "AboutPaintable" :jname "org.allbinary.game.paint.AboutPaintable" :f_displayInfoSingleton nil :f_ABOUT nil :f_info nil :f_developers nil :f_paintableArray nil :f_myFontProcessor nil :f_charHeight 0 :f_aboutBeginWidth 0 :f_infoBeginWidth nil :f_developersBeginWidth nil :f_anchor 0} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    (put this :f_displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
    (put this :f_ABOUT ((CanvasStrings/jm_getInstance) :f_ABOUT))
    
    
    (put this :f_paintableArray @[this])
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    
    
    
    
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
        (set (this :f_info) _info)
        (set (this :f_infoBeginWidth) (JR/tagArray "I" (array/new-filled (length (this :f_info)) 0)))
        (set (this :f_developers) _developers)
        (set (this :f_developersBeginWidth) (JR/tagArray "I" (array/new-filled (length (this :f_developers)) 0)))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (JR/invoke _graphics :jm_getFont))
        (set (this :f_charHeight) (JR/invoke _font :jm_getHeight))
        (set (this :f_aboutBeginWidth) (brshift (JR/invoke _font :jm_stringWidth (this :f_ABOUT)) 1))
        (var _infoSize (length (this :f_info)))
        (do
            (var _index 0)
            (while (< _index _infoSize)
                (do
            (set ((this :f_infoBeginWidth) _index) (brshift (JR/invoke _font :jm_stringWidth ((this :f_info) _index)) 1)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _size (length (this :f_developers)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set ((this :f_developersBeginWidth) _index) (brshift (JR/invoke _font :jm_stringWidth ((this :f_developers) _index)) 1)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_getPaintableArrayInstance (fn jm_getPaintableArrayInstance [this]
        (this :f_paintableArray)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (var _halfWidth (JR/invoke (this :f_displayInfoSingleton) :jm_getLastHalfWidth))
        (JR/invoke _graphics :jm_drawString (this :f_ABOUT) (JR/i32 (- _halfWidth (this :f_aboutBeginWidth))) (JR/i32 (* 2 (this :f_charHeight))) (this :f_anchor))
        (var _infoSize (length (this :f_info)))
        (do
            (var _index 0)
            (while (< _index _infoSize)
                (do
            (JR/invoke _graphics :jm_drawString ((this :f_info) _index) (JR/i32 (- _halfWidth ((this :f_infoBeginWidth) _index))) (JR/i32 (* (JR/i32 (+ 4 _index)) (this :f_charHeight))) (this :f_anchor)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _size (length (this :f_developers)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke _graphics :jm_drawString ((this :f_developers) _index) (JR/i32 (- _halfWidth ((this :f_developersBeginWidth) _index))) (JR/i32 (* (JR/i32 (+ (JR/i32 (+ 5 _infoSize)) _index)) (this :f_charHeight))) (this :f_anchor)))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "AboutPaintable" :java-interfaces ["UpdateMyFontInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_getPaintableArrayInstance jm_getPaintableArrayInstance :jm_getPaintableArrayInstance_0 jm_getPaintableArrayInstance :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} Paintable/jproto))


