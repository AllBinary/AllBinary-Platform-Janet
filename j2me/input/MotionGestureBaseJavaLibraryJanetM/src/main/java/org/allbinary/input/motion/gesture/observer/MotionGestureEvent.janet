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
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance" args))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject :as AllBinaryEventObject)
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))

# Java class MotionGestureEvent
(var jproto nil)
(var jcell_PREVIOUS :jnone)
(var jstatic_PREVIOUS nil)
(var jsetstatic_PREVIOUS nil)
(var jcell_HASHCODE :jnone)
(var jstatic_HASHCODE nil)
(var jsetstatic_HASHCODE nil)
(var jnew_3 nil)
(var jm_getMotionGesture nil)
(var jm_setMotionGesture nil)
(var jm_getPreviousPoint nil)
(var jm_setPreviousPoint nil)
(var jm_getCurrentPoint nil)
(var jm_setCurrentPoint nil)
(var jm_toString nil)
(var jm_getId nil)

(set jstatic_PREVIOUS (fn jstatic_PREVIOUS []
  (when (= jcell_PREVIOUS :jnone) (set jcell_PREVIOUS " Previous: "))
  jcell_PREVIOUS))
(set jsetstatic_PREVIOUS (fn jsetstatic_PREVIOUS [value] (set jcell_PREVIOUS value)))

(set jstatic_HASHCODE (fn jstatic_HASHCODE []
  (when (= jcell_HASHCODE :jnone) (set jcell_HASHCODE " hashcode: "))
  jcell_HASHCODE))
(set jsetstatic_HASHCODE (fn jsetstatic_HASHCODE [value] (set jcell_HASHCODE value)))

    
(set jnew_3 (fn jnew_3 [_source _id _motionGesture]
    (var this (JR/constructorTable @{:jclass "MotionGestureEvent" :jname "org.allbinary.input.motion.gesture.observer.MotionGestureEvent" :f_motionGesture nil :f_id 0 :f_previousPoint nil :f_currentPoint nil :f_commonLabels nil} jproto))
        (JR/initReceiver this AllBinaryEventObject/jproto AllBinaryEventObject/jnew_1 _source)
    (put this :f_motionGesture ((TouchMotionGestureFactory/jm_getInstance) :f_NO_MOTION))
    
    (put this :f_previousPoint ((PointFactory/jm_getInstance) :f_ZERO_ZERO))
    (put this :f_currentPoint ((PointFactory/jm_getInstance) :f_ZERO_ZERO))
    (put this :f_commonLabels (CommonLabels/jm_getInstance))
        (set (this :f_id) _id)
        (JR/invoke this :jm_setMotionGesture _motionGesture)
    this))
    
(set jm_getMotionGesture (fn jm_getMotionGesture [this]
        (this :f_motionGesture)))
    
(set jm_setMotionGesture (fn jm_setMotionGesture [this _motionGesture]
        (set (this :f_motionGesture) _motionGesture)))
    
(set jm_getPreviousPoint (fn jm_getPreviousPoint [this]
        (this :f_previousPoint)))
    
(set jm_setPreviousPoint (fn jm_setPreviousPoint [this _previousPoint]
        (set (this :f_previousPoint) _previousPoint)))
    
(set jm_getCurrentPoint (fn jm_getCurrentPoint [this]
        (this :f_currentPoint)))
    
(set jm_setCurrentPoint (fn jm_setCurrentPoint [this _currentPoint]
        (set (this :f_currentPoint) _currentPoint)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _stringUtil (StringUtil/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (this :f_motionGesture)))
        (JR/invoke _stringBuffer :jm_append ((this :f_commonLabels) :f_CURRENT))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (this :f_currentPoint)))
        (JR/invoke _stringBuffer :jm_append (jstatic_PREVIOUS))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (this :f_previousPoint)))
        (JR/invoke _stringBuffer :jm_append (jstatic_HASHCODE))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_getId (fn jm_getId [this]
        (this :f_id)))

(set jproto (table/setproto @{:java-type "MotionGestureEvent" :java-interfaces [] :jm_getMotionGesture jm_getMotionGesture :jm_getMotionGesture_0 jm_getMotionGesture :jm_setMotionGesture jm_setMotionGesture :types_jm_setMotionGesture_1 ["Any" "MotionGestureInput" ]  :jm_setMotionGesture_1 jm_setMotionGesture :jm_getPreviousPoint jm_getPreviousPoint :jm_getPreviousPoint_0 jm_getPreviousPoint :jm_setPreviousPoint jm_setPreviousPoint :types_jm_setPreviousPoint_1 ["Any" "GPoint" ]  :jm_setPreviousPoint_1 jm_setPreviousPoint :jm_getCurrentPoint jm_getCurrentPoint :jm_getCurrentPoint_0 jm_getCurrentPoint :jm_setCurrentPoint jm_setCurrentPoint :types_jm_setCurrentPoint_1 ["Any" "GPoint" ]  :jm_setCurrentPoint_1 jm_setCurrentPoint :jm_toString jm_toString :jm_toString_0 jm_toString :jm_getId jm_getId :jm_getId_0 jm_getId} AllBinaryEventObject/jproto))


