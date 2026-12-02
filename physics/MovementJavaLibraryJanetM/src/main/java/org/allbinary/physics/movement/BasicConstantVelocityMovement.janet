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
# package org.allbinary.physics.movement

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicDecimal/jstatic_ZERO_BIGDECIMAL [& args] (JR/call jfile "../../../../org/allbinary/logic/math/BasicDecimal" "jstatic_ZERO_BIGDECIMAL" args))
(defn- AxisMathVectorUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/vector/AxisMathVectorUtil" "jm_getInstance" args))
(defn- AngleFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/AngleFactory" "jm_getInstance" args))
(import ./Movement :as Movement)

# Java class BasicConstantVelocityMovement
(var jproto nil)
(var jnew_2 nil)
(var jm_init nil)
(var jm_moveOutsideRadius nil)
(var jm_process nil)
(var jm_toString nil)
(var jm_stop nil)
(var jm_getVelocityProperties nil)
(var jm_setVelocityProperties nil)
(var jm_setSpeedBasicDecimal nil)
(var jm_getSpeedBasicDecimal nil)

    
(set jnew_2 (fn jnew_2 [_basicDecimal _velocityProperties]
    (var this (JR/constructorTable @{:jclass "BasicConstantVelocityMovement" :jname "org.allbinary.physics.movement.BasicConstantVelocityMovement" :f_velocityProperties nil :f_speedBasicDecimal nil :f_axisMathVectorUtil nil} jproto))
    (JR/initReceiver this Movement/jproto Movement/jnew_0)
    
    (put this :f_speedBasicDecimal (BasicDecimal/jstatic_ZERO_BIGDECIMAL))
    (put this :f_axisMathVectorUtil (AxisMathVectorUtil/jm_getInstance))
        (JR/invoke this :jm_setSpeedBasicDecimal _basicDecimal)
        (set (this :f_velocityProperties) _velocityProperties)
    this))
    
(set jm_init (fn jm_init [this _speedBasicDecimal _angle _otherAngle]
        (set (this :f_speedBasicDecimal) _speedBasicDecimal)
        (var _angleFactory (AngleFactory/jm_getInstance))
        (JR/invoke (this :f_velocityProperties) :jm_setVelocityWithBigDecimal _speedBasicDecimal (JR/invoke _angleFactory :jm_getAt _angle) (JR/invoke _angleFactory :jm_getAt _otherAngle))))
    
(set jm_moveOutsideRadius (fn jm_moveOutsideRadius [this _layer _radius _angle _otherAngle]
        (var _scaleFactorValue (JR/invoke (this :f_speedBasicDecimal) :jm_getScaledFactorValue))
        (var _xVector (JR/i32 (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateX _radius _angle) _scaleFactorValue)))
        (var _yVector (JR/i32 (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateY _radius _angle) _scaleFactorValue)))
        (var _zVector (JR/i32 (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateZ _radius _otherAngle) _scaleFactorValue)))
        (JR/invoke _layer :jm_moveDXYZ _xVector _yVector _zVector)))
    
(set jm_process (fn jm_process [this _layer]
        (JR/invoke _layer :jm_moveDXYZ (JR/invoke (JR/invoke (this :f_velocityProperties) :jm_getVelocityXBasicDecimalP) :jm_getScaled) (JR/invoke (JR/invoke (this :f_velocityProperties) :jm_getVelocityYBasicDecimalP) :jm_getScaled) (JR/invoke (JR/invoke (this :f_velocityProperties) :jm_getVelocityZBasicDecimalP) :jm_getScaled))))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (this :f_velocityProperties) :jm_toString)))
    
(set jm_stop (fn jm_stop [this]
        (JR/invoke (this :f_velocityProperties) :jm_zero)))
    
(set jm_getVelocityProperties (fn jm_getVelocityProperties [this]
        (this :f_velocityProperties)))
    
(set jm_setVelocityProperties (fn jm_setVelocityProperties [this _velocityProperties]
        (set (this :f_velocityProperties) _velocityProperties)))
    
(set jm_setSpeedBasicDecimal (fn jm_setSpeedBasicDecimal [this _speedBasicDecimal]
        (set (this :f_speedBasicDecimal) _speedBasicDecimal)))
    
(set jm_getSpeedBasicDecimal (fn jm_getSpeedBasicDecimal [this]
        (this :f_speedBasicDecimal)))

(set jproto (table/setproto @{:java-type "BasicConstantVelocityMovement" :java-interfaces ["VelocityInterfaceCompositeInterface" ] :jm_init jm_init :types_jm_init_3 ["Any" "BasicDecimal" "INT" "INT" ]  :jm_init_3 jm_init :jm_moveOutsideRadius jm_moveOutsideRadius :types_jm_moveOutsideRadius_4 ["Any" "AllBinaryLayer" "LONG" "INT" "INT" ]  :jm_moveOutsideRadius_4 jm_moveOutsideRadius :jm_process jm_process :types_jm_process_1 ["Any" "AllBinaryGameLayer" ]  :jm_process_1 jm_process :jm_toString jm_toString :jm_toString_0 jm_toString :jm_stop jm_stop :jm_stop_0 jm_stop :jm_getVelocityProperties jm_getVelocityProperties :jm_getVelocityProperties_0 jm_getVelocityProperties :jm_setVelocityProperties jm_setVelocityProperties :types_jm_setVelocityProperties_1 ["Any" "BasicVelocityProperties" ]  :jm_setVelocityProperties_1 jm_setVelocityProperties :jm_setSpeedBasicDecimal jm_setSpeedBasicDecimal :types_jm_setSpeedBasicDecimal_1 ["Any" "BasicDecimal" ]  :jm_setSpeedBasicDecimal_1 jm_setSpeedBasicDecimal :jm_getSpeedBasicDecimal jm_getSpeedBasicDecimal :jm_getSpeedBasicDecimal_0 jm_getSpeedBasicDecimal} Movement/jproto))


