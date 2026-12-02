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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ColorFillPaintableFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/paint/ColorFillPaintableFactory" "jm_getInstance" args))
(import ./GameCommandCanvas :as GameCommandCanvas)

# Java class BasicPaintablesCanvas
(var jproto nil)
(var jnew_4 nil)
(var jm_paint nil)

    
(set jnew_4 (fn jnew_4 [_cmdListener _name _allBinaryGameLayerManager _paintableArray]
    (var this (JR/constructorTable @{:jclass "BasicPaintablesCanvas" :jname "org.allbinary.game.displayable.canvas.BasicPaintablesCanvas" :f_paintableArray nil :f_colorFillPaintable nil} jproto))
        (JR/initReceiver this GameCommandCanvas/jproto GameCommandCanvas/jnew_4 _cmdListener _name (JR/invoke _allBinaryGameLayerManager :jm_getBackgroundBasicColor) (JR/invoke _allBinaryGameLayerManager :jm_getForegroundBasicColor))
    
    
        (set (this :f_paintableArray) _paintableArray)
        (set (this :f_colorFillPaintable) (JR/invoke (ColorFillPaintableFactory/jm_getInstance) :jm_getInstance (JR/invoke _allBinaryGameLayerManager :jm_getBackgroundBasicColor) false))
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_colorFillPaintable) :jm_paint _graphics)
        (JR/invoke _graphics :jm_setColor (this :f_foregroundColor))
        (do
            (var _index (JR/i32 (- (length (this :f_paintableArray)) 1)))
            (while (>= _index 0)
                (do
            (JR/invoke ((this :f_paintableArray) _index) :jm_paint _graphics))
                (do (set _index (JR/i32 (- _index 1))))))
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_paint _graphics)))

(set jproto (table/setproto @{:java-type "BasicPaintablesCanvas" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} GameCommandCanvas/jproto))


