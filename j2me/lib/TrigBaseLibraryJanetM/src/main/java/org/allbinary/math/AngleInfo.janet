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
# package org.allbinary.math

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- AngleIncrementInfoFactory/jm_getInstance [& args] (JR/call jfile "./AngleIncrementInfoFactory" "jm_getInstance" args))
(defn- FrameUtil/jm_getInstance [& args] (JR/call jfile "./FrameUtil" "jm_getInstance" args))

# Java class AngleInfo
(var jproto nil)
(var jcell_ANGLE :jnone)
(var jstatic_ANGLE nil)
(var jsetstatic_ANGLE nil)
(var jnew_1 nil)
(var jm_getInstance nil)
(var jm_adjustAngle nil)
(var jm_getAngle nil)
(var jm_setAngle nil)
(var jm_getAngleIncrementInfo nil)
(var jm_toString nil)

(set jstatic_ANGLE (fn jstatic_ANGLE []
  (when (= jcell_ANGLE :jnone) (set jcell_ANGLE "Angle: "))
  jcell_ANGLE))
(set jsetstatic_ANGLE (fn jsetstatic_ANGLE [value] (set jcell_ANGLE value)))

    
(set jm_getInstance (fn jm_getInstance [_angleIncrement]
        (jnew_1 (JR/invoke (AngleIncrementInfoFactory/jm_getInstance) :jm_getAt _angleIncrement))))
    
(set jnew_1 (fn jnew_1 [_angleIncrementInfo]
    (var this (JR/constructorTable @{:jclass "AngleInfo" :jname "org.allbinary.math.AngleInfo" :f_angleIncrementInfo nil :f_angle 0 :f_frameUtil nil} jproto))
    
    (put this :f_angle 0)
    (put this :f_frameUtil (FrameUtil/jm_getInstance))
        (set (this :f_angleIncrementInfo) _angleIncrementInfo)
    this))
    
(set jm_adjustAngle (fn jm_adjustAngle [this _frame]
        (var _newAngle (JR/i32 (- (JR/i32 (* (JR/invoke (this :f_angleIncrementInfo) :jm_getAngleIncrement) _frame)) 90)))
        (JR/invoke this :jm_setAngle (JR/i16 (JR/invoke (this :f_frameUtil) :jm_adjustAngleToFrameAngle _newAngle)))))
    
(set jm_getAngle (fn jm_getAngle [this]
        (this :f_angle)))
    
(set jm_setAngle (fn jm_setAngle [this _angle]
        (set (this :f_angle) _angle)))
    
(set jm_getAngleIncrementInfo (fn jm_getAngleIncrementInfo [this]
        (this :f_angleIncrementInfo)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (jstatic_ANGLE))
        (JR/invoke _stringBuffer :jm_appendshort (this :f_angle))
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (JR/invoke this :jm_getAngleIncrementInfo)))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "AngleInfo" :java-interfaces [] :jm_adjustAngle jm_adjustAngle :jm_adjustAngle_1 jm_adjustAngle :jm_getAngle jm_getAngle :jm_getAngle_0 jm_getAngle :jm_setAngle jm_setAngle :jm_setAngle_1 jm_setAngle :jm_getAngleIncrementInfo jm_getAngleIncrementInfo :jm_getAngleIncrementInfo_0 jm_getAngleIncrementInfo :jm_toString jm_toString :jm_toString_0 jm_toString})


