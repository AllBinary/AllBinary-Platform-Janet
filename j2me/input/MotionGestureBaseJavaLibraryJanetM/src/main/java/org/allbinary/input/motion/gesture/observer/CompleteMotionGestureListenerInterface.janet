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
# package org.allbinary.input.motion.gesture.observer

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class CompleteMotionGestureListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onMotionGestureCompleted nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CompleteMotionGestureListenerInterface" :jname "org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface"} jproto))
    this))

    
(set jm_onMotionGestureCompleted (fn jm_onMotionGestureCompleted [this _list]
    (error (JR/newException "AbstractMethodError" "onMotionGestureCompleted"))))

(set jproto @{:java-type "CompleteMotionGestureListenerInterface" :java-interfaces [] :jm_onMotionGestureCompleted jm_onMotionGestureCompleted :types_jm_onMotionGestureCompleted_1 ["Any" "BasicArrayList" ]  :jm_onMotionGestureCompleted_1 jm_onMotionGestureCompleted})


