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
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(import ../../../../org/allbinary/graphics/paint/Paintable :as Paintable)

#SwtToJ2ME
# Java class FullScreenPaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_updateMeasurement nil)
(var jm_paint nil)

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jnew_0)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "FullScreenPaintable" :f_displayInfo nil :f_myFontProcessor nil :f_FULLSCREEN_TEXT nil :f_anchor 0 :f_Y 0 :f_beginWidth 0} jproto))
    (put this :f_displayInfo (DisplayInfoSingleton/jm_getInstance))
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_FULLSCREEN_TEXT "F11 - Toggle Fullscreen")
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
    
    
    (JR/superInit this (Paintable/jnew_0))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (:jm_getFont _graphics))
        (set (this :f_Y) (JR/i32 (* 4 (:jm_getHeight _font))))
        (set (this :f_beginWidth) (brshift (:jm_stringWidth _font (this :f_FULLSCREEN_TEXT)) 1))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_process (this :f_myFontProcessor) _graphics)
        (var _halfWidth (:jm_getLastHalfWidth (this :f_displayInfo)))
        (var _height (:jm_getLastHeight (this :f_displayInfo)))
        (:jm_drawString _graphics (this :f_FULLSCREEN_TEXT) (JR/i32 (- _halfWidth (this :f_beginWidth))) (JR/i32 (- _height (this :f_Y))) (this :f_anchor))))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_paint jm_paint} Paintable/jproto))


