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
(import ./RectangleFilledAnimation :as RectangleFilledAnimation)

# Java class RectangleFilledAdjustedAnimation
(var jproto nil)
(var jnew_5 nil)
(var jm_nextFrame nil)
(var jm_paintXY nil)
(var jm_setOffsetX nil)
(var jm_setOffsetY nil)
(var jm_getBasicColorP nil)
(var jm_setBasicColorP nil)

    
(set jnew_5 (fn jnew_5 [_width _height _offsetX _offsetY _basicColor]
    (var this (JR/constructorTable @{:jclass "RectangleFilledAdjustedAnimation" :jname "org.allbinary.animation.vector.RectangleFilledAdjustedAnimation" :f_offsetX 0 :f_offsetY 0} jproto))
        (JR/initReceiver this RectangleFilledAnimation/jproto RectangleFilledAnimation/jnew_3 _width _height _basicColor)
    
    
        (set (this :f_offsetX) _offsetX)
        (set (this :f_offsetY) _offsetY)
        (JR/invoke this :jm_setBasicColorP _basicColor)
    this))
    
(set jm_nextFrame (fn jm_nextFrame [this]
    nil))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP3 _graphics (JR/invoke this :jm_getBasicColorP) (JR/invoke this :jm_getColor))
        (JR/invokeFrom RectangleFilledAnimation/jproto this :jm_paintXY _graphics (JR/i32 (+ _x (this :f_offsetX))) (JR/i32 (+ _y (this :f_offsetY))))))
    
(set jm_setOffsetX (fn jm_setOffsetX [this _offsetX]
        (set (this :f_offsetX) _offsetX)))
    
(set jm_setOffsetY (fn jm_setOffsetY [this _offsetY]
        (set (this :f_offsetY) _offsetY)))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
        (JR/invokeFrom RectangleFilledAnimation/jproto this :jm_getBasicColorP)))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (JR/invokeFrom RectangleFilledAnimation/jproto this :jm_setBasicColorP _basicColor)))

(set jproto (table/setproto @{:java-type "RectangleFilledAdjustedAnimation" :java-interfaces ["ColorCompositeInterface" ] :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_setOffsetX jm_setOffsetX :jm_setOffsetX_1 jm_setOffsetX :jm_setOffsetY jm_setOffsetY :jm_setOffsetY_1 jm_setOffsetY :jm_getBasicColorP jm_getBasicColorP :jm_getBasicColorP_0 jm_getBasicColorP :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP} RectangleFilledAnimation/jproto))


