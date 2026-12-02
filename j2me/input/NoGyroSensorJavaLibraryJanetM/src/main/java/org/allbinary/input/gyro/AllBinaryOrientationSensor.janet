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
# package org.allbinary.input.gyro

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NoCompleteMotionGestureInputEventListener/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/motion/action/NoCompleteMotionGestureInputEventListener" "jm_getInstance" args))
(import ../../../../org/allbinary/input/AllBinarySensor :as AllBinarySensor)

# Java class AllBinaryOrientationSensor
(var jproto nil)
(var jcell_NULL_ALLBINARY_ORIENTATION_SENSOR :jnone)
(var jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR nil)
(var jsetstatic_NULL_ALLBINARY_ORIENTATION_SENSOR nil)
(var jnew_0 nil)
(var jm_setListener nil)
(var jm_getOrientation nil)

(set jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR (fn jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR []
  (when (= jcell_NULL_ALLBINARY_ORIENTATION_SENSOR :jnone) (set jcell_NULL_ALLBINARY_ORIENTATION_SENSOR (jnew_0)))
  jcell_NULL_ALLBINARY_ORIENTATION_SENSOR))
(set jsetstatic_NULL_ALLBINARY_ORIENTATION_SENSOR (fn jsetstatic_NULL_ALLBINARY_ORIENTATION_SENSOR [value] (set jcell_NULL_ALLBINARY_ORIENTATION_SENSOR value)))

    
(set jm_setListener (fn jm_setListener [this _completeMotionGestureInputEventListenerInterface]
        (set (this :f_listener) _completeMotionGestureInputEventListenerInterface)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinaryOrientationSensor" :jname "org.allbinary.input.gyro.AllBinaryOrientationSensor" :f_listener nil} jproto))
    (JR/initReceiver this AllBinarySensor/jproto AllBinarySensor/jnew_0)
    (put this :f_listener (NoCompleteMotionGestureInputEventListener/jm_getInstance))
    this))
    
(set jm_getOrientation (fn jm_getOrientation [this]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))

(set jproto (table/setproto @{:java-type "AllBinaryOrientationSensor" :java-interfaces [] :jm_setListener jm_setListener :types_jm_setListener_1 ["Any" "CompleteMotionGestureInputEventListenerInterface" ]  :jm_setListener_1 jm_setListener :jm_getOrientation jm_getOrientation :jm_getOrientation_0 jm_getOrientation} AllBinarySensor/jproto))


