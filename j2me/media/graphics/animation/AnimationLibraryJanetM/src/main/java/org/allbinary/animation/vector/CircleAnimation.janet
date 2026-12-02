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
(defn- AngleFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/AngleFactory" "jm_getInstance" args))

# Java class CircleAnimation
(var jproto nil)
(var jnew_3 nil)
(var jm_nextFrame nil)
(var jm_paintXY nil)
(var jm_getBasicColorP nil)
(var jm_setBasicColorP nil)

    
(set jnew_3 (fn jnew_3 [_width _height _basicColor]
    (var this (JR/constructorTable @{:jclass "CircleAnimation" :jname "org.allbinary.animation.vector.CircleAnimation" :f_TOTAL_ANGLE 0 :f_width 0 :f_height 0} jproto))
    (JR/initReceiver this Animation/jproto Animation/jnew_0)
    (put this :f_TOTAL_ANGLE ((AngleFactory/jm_getInstance) :f_TOTAL_ANGLE))
    
    
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (JR/invoke this :jm_setBasicColorP _basicColor)
    this))
    
(set jm_nextFrame (fn jm_nextFrame [this]
    nil))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP3 _graphics (JR/invoke this :jm_getBasicColorP) (JR/invoke this :jm_getColor))
        (JR/invoke _graphics :jm_drawArc _x _y (this :f_width) (this :f_height) 0 (this :f_TOTAL_ANGLE))))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
        (JR/invokeFrom Animation/jproto this :jm_getBasicColorP)))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (JR/invokeFrom Animation/jproto this :jm_setBasicColorP _basicColor)))

(set jproto (table/setproto @{:java-type "CircleAnimation" :java-interfaces ["ColorCompositeInterface" ] :jm_nextFrame jm_nextFrame :jm_nextFrame_0 jm_nextFrame :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_getBasicColorP jm_getBasicColorP :jm_getBasicColorP_0 jm_getBasicColorP :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP} Animation/jproto))


