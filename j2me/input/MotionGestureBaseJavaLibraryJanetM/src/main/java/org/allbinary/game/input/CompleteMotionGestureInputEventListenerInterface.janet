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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/logic/util/event/EventListenerInterface :as EventListenerInterface)

# Java class CompleteMotionGestureInputEventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onCompleteMotionGestureInputEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CompleteMotionGestureInputEventListenerInterface" :jname "org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface"} jproto))
    this))

    
(set jm_onCompleteMotionGestureInputEvent (fn jm_onCompleteMotionGestureInputEvent [this _completeMotionGestureInputEvent]
    (error (JR/newException "AbstractMethodError" "onCompleteMotionGestureInputEvent"))))

(set jproto @{:java-type "CompleteMotionGestureInputEventListenerInterface" :java-interfaces ["EventListenerInterface" ] :jm_onCompleteMotionGestureInputEvent jm_onCompleteMotionGestureInputEvent :types_jm_onCompleteMotionGestureInputEvent_1 ["Any" "CompleteMotionGestureInputEvent" ]  :jm_onCompleteMotionGestureInputEvent_1 jm_onCompleteMotionGestureInputEvent})


