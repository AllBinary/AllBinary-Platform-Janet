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
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(import ./ColorFillBasePaintable :as ColorFillBasePaintable)

# Java class ColorFillPaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paint nil)

    
(set jnew_1 (fn jnew_1 [_basicColor]
    (var this (JR/constructorTable @{:jclass "ColorFillPaintable" :jname "org.allbinary.game.paint.ColorFillPaintable" :f_displayInfoSingleton nil} jproto))
        (JR/initReceiver this ColorFillBasePaintable/jproto ColorFillBasePaintable/jnew_1 _basicColor)
    (put this :f_displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke _graphics :jm_setColor (this :f_colorP))
        (JR/invoke _graphics :jm_fillRect 0 0 (JR/invoke (this :f_displayInfoSingleton) :jm_getLastWidth) (JR/invoke (this :f_displayInfoSingleton) :jm_getLastHeight))))

(set jproto (table/setproto @{:java-type "ColorFillPaintable" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} ColorFillBasePaintable/jproto))


