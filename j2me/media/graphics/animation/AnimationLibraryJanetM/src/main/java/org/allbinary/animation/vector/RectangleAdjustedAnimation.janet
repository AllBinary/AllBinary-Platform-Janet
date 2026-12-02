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
# package org.allbinary.animation.vector

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/animation/Animation :as Animation)

# Java class RectangleAdjustedAnimation
(var jproto nil)
(var jnew_5 nil)
(var jm_nextFrame nil)
(var jm_paintXY nil)
(var jm_setWidth nil)
(var jm_setHeight nil)
(var jm_setOffsetX nil)
(var jm_setOffsetY nil)
(var jm_getBasicColorP nil)
(var jm_setBasicColorP nil)

    
(set jnew_5 (fn jnew_5 [_width _height _offsetX _offsetY _basicColor]
    (var this (JR/constructorTable @{:jclass "RectangleAdjustedAnimation" :jname "org.allbinary.animation.vector.RectangleAdjustedAnimation" :f_width 0 :f_height 0 :f_offsetX 0 :f_offsetY 0} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
    
    
    
    
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_offsetX) _offsetX)
        (set (this :f_offsetY) _offsetY)
        (JR/invoke this :jm_setBasicColorP _basicColor)
    this))
    
(set jm_nextFrame (fn jm_nextFrame [this]
    nil))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP3 _graphics (JR/invoke this :jm_getBasicColorP) (JR/invoke this :jm_getColor))
        (JR/invoke _graphics :jm_drawRect (JR/i32 (+ _x (this :f_offsetX))) (JR/i32 (+ _y (this :f_offsetY))) (this :f_width) (this :f_height))))
    
(set jm_setWidth (fn jm_setWidth [this _width]
        (set (this :f_width) _width)))
    
(set jm_setHeight (fn jm_setHeight [this _height]
        (set (this :f_height) _height)))
    
(set jm_setOffsetX (fn jm_setOffsetX [this _offsetX]
        (set (this :f_offsetX) _offsetX)))
    
(set jm_setOffsetY (fn jm_setOffsetY [this _offsetY]
        (set (this :f_offsetY) _offsetY)))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
        (JR/invokeFrom Animation/jproto this :jm_getBasicColorP)))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (JR/invokeFrom Animation/jproto this :jm_setBasicColorP _basicColor)))

(set jproto (table/setproto @{:java-type "RectangleAdjustedAnimation" :java-interfaces ["ColorCompositeInterface" ] :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_setWidth jm_setWidth :jm_setWidth_1 jm_setWidth :jm_setHeight jm_setHeight :jm_setHeight_1 jm_setHeight :jm_setOffsetX jm_setOffsetX :jm_setOffsetX_1 jm_setOffsetX :jm_setOffsetY jm_setOffsetY :jm_setOffsetY_1 jm_setOffsetY :jm_getBasicColorP jm_getBasicColorP :jm_getBasicColorP_0 jm_getBasicColorP :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP} Animation/jproto))


