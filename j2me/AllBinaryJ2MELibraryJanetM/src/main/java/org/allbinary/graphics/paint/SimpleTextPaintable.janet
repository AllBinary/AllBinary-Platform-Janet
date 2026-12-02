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
# package org.allbinary.graphics.paint

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(import ./Paintable :as Paintable)

# Java class SimpleTextPaintable
(var jproto nil)
(var jnew_2 nil)
(var jm_updateMeasurement nil)
(var jm_paint nil)
(var jm_setBasicColorP nil)
(var jm_getBasicColorP nil)
(var jm_setText nil)
(var jm_getText nil)

    
(set jnew_2 (fn jnew_2 [_text _basicColor]
    (var this (JR/constructorTable @{:jclass "SimpleTextPaintable" :jname "org.allbinary.graphics.paint.SimpleTextPaintable" :f_displayInfoSingleton nil :f_updateMyFontProcessor nil :f_myFontProcessor nil :f_text nil :f_basicColor nil :f_topScoresWidth 0 :f_fontHeight 0 :f_anchor 0} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    (put this :f_displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
    (put this :f_updateMyFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_myFontProcessor (this :f_updateMyFontProcessor))
    
    
    (put this :f_topScoresWidth 0)
    (put this :f_fontHeight 0)
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
        (set (this :f_text) _text)
        (set (this :f_basicColor) _basicColor)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (JR/invoke _graphics :jm_getFont))
        (set (this :f_topScoresWidth) (brshift (JR/invoke _font :jm_stringWidth (this :f_text)) 1))
        (set (this :f_fontHeight) (JR/invoke _font :jm_getHeight))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (var _width ((JR/invoke (this :f_displayInfoSingleton) :jm_getLast) ((this :f_displayInfoSingleton) :f_WIDTH)))
        (JR/invoke _graphics :jm_setColor (JR/invoke (JR/invoke this :jm_getBasicColorP) :jm_intValue))
        (JR/invoke _graphics :jm_drawString (this :f_text) (JR/i32 (- (brshift _width 1) (this :f_topScoresWidth))) (this :f_fontHeight) (this :f_anchor))))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (set (this :f_basicColor) _basicColor)))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
        (this :f_basicColor)))
    
(set jm_setText (fn jm_setText [this _text]
        (set (this :f_text) _text)
        (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))))
    
(set jm_getText (fn jm_getText [this]
        (this :f_text)))

(set jproto (table/setproto @{:java-type "SimpleTextPaintable" :java-interfaces ["UpdateMyFontInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP :jm_getBasicColorP jm_getBasicColorP :jm_getBasicColorP_0 jm_getBasicColorP :jm_setText jm_setText :types_jm_setText_1 ["Any" "String" ]  :jm_setText_1 jm_setText :jm_getText jm_getText :jm_getText_0 jm_getText} Paintable/jproto))


