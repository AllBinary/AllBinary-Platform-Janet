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
(defn- BasicVelocityProperties/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/physics/velocity/BasicVelocityProperties" "jnew_0" args))
(defn- BasicDecimal/jstatic_ZERO_BIGDECIMAL [& args] (JR/call jfile "../../../../org/allbinary/logic/math/BasicDecimal" "jstatic_ZERO_BIGDECIMAL" args))
(defn- AxisMathVectorUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/vector/AxisMathVectorUtil" "jm_getInstance" args))
(defn- AngleFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/AngleFactory" "jm_getInstance" args))
(import ./Movement :as Movement)

# Java class ConstantVelocityNotifyViewChangeMovement
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_moveOutsideRadius nil)
(var jm_process nil)
(var jm_stop nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ConstantVelocityNotifyViewChangeMovement" :jname "org.allbinary.physics.movement.ConstantVelocityNotifyViewChangeMovement" :f_basicVelocityProperties nil :f_speedBasicDecimal nil :f_axisMathVectorUtil nil} jproto))
    (JR/initReceiver this Movement/jproto Movement/jnew_0)
    
    
    (put this :f_axisMathVectorUtil (AxisMathVectorUtil/jm_getInstance))
        (set (this :f_speedBasicDecimal) (BasicDecimal/jstatic_ZERO_BIGDECIMAL))
        (set (this :f_basicVelocityProperties) (BasicVelocityProperties/jnew_0))
    this))
    
(set jm_init (fn jm_init [this _speedBasicDecimal _angle _otherAngle]
        (set (this :f_speedBasicDecimal) _speedBasicDecimal)
        (var _angleFactory (AngleFactory/jm_getInstance))
        (JR/invoke (this :f_basicVelocityProperties) :jm_setVelocityWithBigDecimal _speedBasicDecimal (JR/invoke _angleFactory :jm_getAt _angle) (JR/invoke _angleFactory :jm_getAt _otherAngle))))
    
(set jm_moveOutsideRadius (fn jm_moveOutsideRadius [this _layer _radius _angle _otherAngle]
        (var _scaleFactorValue (JR/invoke (this :f_speedBasicDecimal) :jm_getScaledFactorValue))
        (var _xVector (JR/i32 (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateX _radius _angle) _scaleFactorValue)))
        (var _yVector (JR/i32 (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateY _radius _angle) _scaleFactorValue)))
        (var _zVector (JR/i32 (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateZ _radius _otherAngle) _scaleFactorValue)))
        (JR/invoke _layer :jm_moveDXYZ _xVector _yVector _zVector)))
    
(set jm_process (fn jm_process [this _layer]
        (var _x (JR/invoke (JR/invoke (this :f_basicVelocityProperties) :jm_getVelocityXBasicDecimalP) :jm_getScaled))
        (var _y (JR/invoke (JR/invoke (this :f_basicVelocityProperties) :jm_getVelocityYBasicDecimalP) :jm_getScaled))
        (var _z (JR/invoke (JR/invoke (this :f_basicVelocityProperties) :jm_getVelocityZBasicDecimalP) :jm_getScaled))
        (JR/invoke _layer :jm_moveDXYZ _x _y _z)
        (if (or (or (not= _x 0) (not= _y 0)) (not= _z 0))
            (do
            (JR/invoke _layer :jm_onViewPositionChangeEvent)))))
    
(set jm_stop (fn jm_stop [this]
        (JR/invoke (this :f_basicVelocityProperties) :jm_zero)))

(set jproto (table/setproto @{:java-type "ConstantVelocityNotifyViewChangeMovement" :java-interfaces [] :jm_init jm_init :types_jm_init_3 ["Any" "BasicDecimal" "INT" "INT" ]  :jm_init_3 jm_init :jm_moveOutsideRadius jm_moveOutsideRadius :types_jm_moveOutsideRadius_4 ["Any" "AllBinaryLayer" "LONG" "INT" "INT" ]  :jm_moveOutsideRadius_4 jm_moveOutsideRadius :jm_process jm_process :types_jm_process_1 ["Any" "AllBinaryGameLayer" ]  :jm_process_1 jm_process :jm_stop jm_stop :jm_stop_0 jm_stop} Movement/jproto))


