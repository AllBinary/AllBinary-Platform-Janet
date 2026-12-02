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
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/graphics/paint/Paintable :as Paintable)

# Java class ColorFillBasePaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_setBasicColorP nil)
(var jm_getBasicColorP nil)
(var jm_getColor nil)
(var jm_setColor nil)
(var jm_paint nil)

    
(set jnew_1 (fn jnew_1 [_basicColor]
    (var this (JR/constructorTable @{:jclass "ColorFillBasePaintable" :jname "org.allbinary.game.paint.ColorFillBasePaintable" :f_basicColor nil :f_colorP 0} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    (put this :f_basicColor ((BasicColorFactory/jm_getInstance) :f_WHITE))
    
        (JR/invoke this :jm_setBasicColorP _basicColor)
    this))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (set (this :f_basicColor) _basicColor)
        (JR/invoke this :jm_setColor (JR/invoke (JR/invoke this :jm_getBasicColorP) :jm_intValue))))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
        (this :f_basicColor)))
    
(set jm_getColor (fn jm_getColor [this]
        (this :f_colorP)))
    
(set jm_setColor (fn jm_setColor [this _color]
        (set (this :f_colorP) _color)))
    
(set jm_paint (fn jm_paint [this _graphics]
    nil))

(set jproto (table/setproto @{:java-type "ColorFillBasePaintable" :java-interfaces ["ColorCompositeInterface" ] :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP :jm_getBasicColorP jm_getBasicColorP :jm_getBasicColorP_0 jm_getBasicColorP :jm_getColor jm_getColor :jm_getColor_0 jm_getColor :jm_setColor jm_setColor :jm_setColor_1 jm_setColor :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} Paintable/jproto))


