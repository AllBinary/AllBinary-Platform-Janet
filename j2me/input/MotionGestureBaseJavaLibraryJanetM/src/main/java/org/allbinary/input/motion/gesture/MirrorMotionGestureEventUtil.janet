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
# package org.allbinary.input.motion.gesture

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- MotionEventCircularPool/jm_createPool [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/observer/MotionEventCircularPool" "jm_createPool" args))
(import ../../../../../java/lang/Integer :as Integer)

# Java class MirrorMotionGestureEventUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_mirrorVerticle nil)
(var jm_getNewX nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "MirrorMotionGestureEventUtil" :jname "org.allbinary.input.motion.gesture.MirrorMotionGestureEventUtil" :f_motionEventCircularPool nil} jproto))
    
        (set (this :f_motionEventCircularPool) (MotionEventCircularPool/jm_createPool (Integer/jstatic_MAX_VALUE)))
    this))
    
(set jm_mirrorVerticle (fn jm_mirrorVerticle [this _motionGestureEvent _halfWidth]
        (var _event (JR/invoke (this :f_motionEventCircularPool) :jm_getInstance (JR/invoke _motionGestureEvent :jm_getMotionGesture)))
        (var _previousNewX (JR/invoke this :jm_getNewX (JR/invoke (JR/invoke _motionGestureEvent :jm_getPreviousPoint) :jm_getX) _halfWidth))
        (var _currentNewX (JR/invoke this :jm_getNewX (JR/invoke (JR/invoke _motionGestureEvent :jm_getCurrentPoint) :jm_getX) _halfWidth))
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _mirroredPreviousPoint (JR/invoke _pointFactory :jm_createXY _previousNewX (JR/invoke (JR/invoke _motionGestureEvent :jm_getPreviousPoint) :jm_getY)))
        (var _mirroredCurrentPoint (JR/invoke _pointFactory :jm_createXY _currentNewX (JR/invoke (JR/invoke _motionGestureEvent :jm_getCurrentPoint) :jm_getY)))
        (JR/invoke _event :jm_setPreviousPoint _mirroredPreviousPoint)
        (JR/invoke _event :jm_setCurrentPoint _mirroredCurrentPoint)
        _event))
    
(set jm_getNewX (fn jm_getNewX [this _x _halfWidth]
        (var _newX 0)
        (if (> _x _halfWidth)
            (do
            (set _newX (JR/i32 (- _halfWidth (JR/i32 (- _x _halfWidth))))))
            (do
            (set _newX (JR/i32 (+ _halfWidth (JR/i32 (- _halfWidth _x)))))))
        _newX))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))

(set jproto @{:java-type "MirrorMotionGestureEventUtil" :java-interfaces [] :jm_mirrorVerticle jm_mirrorVerticle :types_jm_mirrorVerticle_2 ["Any" "MotionGestureEvent" "INT" ]  :jm_mirrorVerticle_2 jm_mirrorVerticle :jm_getNewX jm_getNewX :jm_getNewX_2 jm_getNewX})


