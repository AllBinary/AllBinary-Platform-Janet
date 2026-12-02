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
# package org.allbinary.game.physics.velocity

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- DirectionUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/direction/DirectionUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicDecimal/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/BasicDecimal" "jnew_1" args))
(defn- AxisMathVectorUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/vector/AxisMathVectorUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))

# Java class BasicVelocityProperties
(var jproto nil)
(var jnew_0 nil)
(var jm_zero nil)
(var jm_getVelocityXBasicDecimalP nil)
(var jm_getVelocityYBasicDecimalP nil)
(var jm_getVelocityZBasicDecimalP nil)
(var jm_setVelocityWithBigDecimalAndDirection nil)
(var jm_setVelocityWithDirection nil)
(var jm_addVelocityWithBigDecimalAndDirection nil)
(var jm_addVelocityWithDirection nil)
(var jm_setVelocityWithBigDecimal nil)
(var jm_addVelocityWithBigDecimal nil)
(var jm_setVelocity nil)
(var jm_addVelocity nil)
(var jm_setVelocityi nil)
(var jm_addVelocityi nil)
(var jm_toString nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BasicVelocityProperties" :jname "org.allbinary.game.physics.velocity.BasicVelocityProperties" :f_logUtil nil :f_velocityXBasicDecimal nil :f_velocityYBasicDecimal nil :f_velocityZBasicDecimal nil :f_axisMathVectorUtil nil :f_directionUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    (put this :f_axisMathVectorUtil (AxisMathVectorUtil/jm_getInstance))
    (put this :f_directionUtil (DirectionUtil/jm_getInstance))
        (set (this :f_velocityXBasicDecimal) (BasicDecimal/jnew_1 0))
        (set (this :f_velocityYBasicDecimal) (BasicDecimal/jnew_1 0))
        (set (this :f_velocityZBasicDecimal) (BasicDecimal/jnew_1 0))
    this))
    
(set jm_zero (fn jm_zero [this]
        (JR/invoke (this :f_velocityXBasicDecimal) :jm_setint 0)
        (JR/invoke (this :f_velocityYBasicDecimal) :jm_setint 0)
        (JR/invoke (this :f_velocityZBasicDecimal) :jm_setint 0)))
    
(set jm_getVelocityXBasicDecimalP (fn jm_getVelocityXBasicDecimalP [this]
        (this :f_velocityXBasicDecimal)))
    
(set jm_getVelocityYBasicDecimalP (fn jm_getVelocityYBasicDecimalP [this]
        (this :f_velocityYBasicDecimal)))
    
(set jm_getVelocityZBasicDecimalP (fn jm_getVelocityZBasicDecimalP [this]
        (this :f_velocityZBasicDecimal)))
    
(set jm_setVelocityWithBigDecimalAndDirection (fn jm_setVelocityWithBigDecimalAndDirection [this _magnitudeBasicDecimal _direction _otherDirection]
        (var _angle (JR/invoke (this :f_directionUtil) :jm_getAngle _direction))
        (var _otherAngle (JR/invoke (this :f_directionUtil) :jm_getAngle _otherDirection))
        (JR/invoke this :jm_setVelocityWithBigDecimal _magnitudeBasicDecimal _angle _otherAngle)))
    
(set jm_setVelocityWithDirection (fn jm_setVelocityWithDirection [this _magnitude _direction _otherDirection]
        (var _angle (JR/invoke (this :f_directionUtil) :jm_getAngle _direction))
        (var _otherAngle (JR/invoke (this :f_directionUtil) :jm_getAngle _otherDirection))
        (JR/invoke this :jm_setVelocity _magnitude _angle _otherAngle)))
    
(set jm_addVelocityWithBigDecimalAndDirection (fn jm_addVelocityWithBigDecimalAndDirection [this _magnitudeBasicDecimal _direction _otherDirection]
        (var _angle (JR/invoke (this :f_directionUtil) :jm_getAngle _direction))
        (var _otherAngle (JR/invoke (this :f_directionUtil) :jm_getAngle _otherDirection))
        (JR/invoke this :jm_addVelocityWithBigDecimal _magnitudeBasicDecimal _angle _otherAngle)))
    
(set jm_addVelocityWithDirection (fn jm_addVelocityWithDirection [this _magnitude _direction _otherDirection]
        (var _angle (JR/invoke (this :f_directionUtil) :jm_getAngle _direction))
        (var _otherAngle (JR/invoke (this :f_directionUtil) :jm_getAngle _otherDirection))
        (JR/invoke this :jm_addVelocity _magnitude _angle _otherAngle)))
    
(set jm_setVelocityWithBigDecimal (fn jm_setVelocityWithBigDecimal [this _magnitudeBasicDecimal _angle _otherAngle]
        (var _magnitude (JR/invoke _magnitudeBasicDecimal :jm_getUnscaled))
        (JR/invoke this :jm_setVelocity _magnitude _angle _otherAngle)))
    
(set jm_addVelocityWithBigDecimal (fn jm_addVelocityWithBigDecimal [this _magnitudeBasicDecimal _angle _otherAngle]
        (var _magnitude (JR/invoke _magnitudeBasicDecimal :jm_getUnscaled))
        (JR/invoke this :jm_addVelocity _magnitude _angle _otherAngle)))
    
(set jm_setVelocity (fn jm_setVelocity [this _magnitude _angle _otherAngle]
        (JR/invoke this :jm_setVelocityi _magnitude (JR/invoke _angle :jm_getValue) (JR/invoke _otherAngle :jm_getValue))))
    
(set jm_addVelocity (fn jm_addVelocity [this _magnitude _angle _otherAngle]
        (JR/invoke this :jm_addVelocityi _magnitude (JR/invoke _angle :jm_getValue) (JR/invoke _otherAngle :jm_getValue))))
    
(set jm_setVelocityi (fn jm_setVelocityi [this _magnitude _angle _otherAngle]
        (var _xVector (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateX _magnitude _angle) (JR/invoke (this :f_velocityXBasicDecimal) :jm_getScaledFactorValue)))
        (var _yVector (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateY _magnitude _angle) (JR/invoke (this :f_velocityYBasicDecimal) :jm_getScaledFactorValue)))
        (var _zVector (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateZ _magnitude _otherAngle) (JR/invoke (this :f_velocityZBasicDecimal) :jm_getScaledFactorValue)))
        (JR/invoke (this :f_velocityXBasicDecimal) :jm_setlong _xVector)
        (JR/invoke (this :f_velocityYBasicDecimal) :jm_setlong _yVector)
        (JR/invoke (this :f_velocityZBasicDecimal) :jm_setlong _zVector)))
    
(set jm_addVelocityi (fn jm_addVelocityi [this _magnitude _angle _otherAngle]
        (var _xVector (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateX _magnitude _angle) (JR/invoke (this :f_velocityXBasicDecimal) :jm_getScaledFactorValue)))
        (var _yVector (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateY _magnitude _angle) (JR/invoke (this :f_velocityYBasicDecimal) :jm_getScaledFactorValue)))
        (var _zVector (JR/ldiv (JR/invoke (this :f_axisMathVectorUtil) :jm_calculateZ _magnitude _otherAngle) (JR/invoke (this :f_velocityZBasicDecimal) :jm_getScaledFactorValue)))
        (JR/invoke (this :f_velocityXBasicDecimal) :jm_addlong _xVector)
        (JR/invoke (this :f_velocityYBasicDecimal) :jm_addlong _yVector)
        (JR/invoke (this :f_velocityZBasicDecimal) :jm_addlong _zVector)))
    
(set jm_toString (fn jm_toString [this]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _positionStrings (PositionStrings/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (var _stringUtil (StringUtil/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append "Velocity ")
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_X_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (this :f_velocityXBasicDecimal)))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_Y_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (this :f_velocityYBasicDecimal)))
        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_Z_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (this :f_velocityZBasicDecimal)))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "BasicVelocityProperties" :java-interfaces ["BasicVelocityInterface" ] :jm_zero jm_zero :jm_zero_0 jm_zero :jm_getVelocityXBasicDecimalP jm_getVelocityXBasicDecimalP :jm_getVelocityXBasicDecimalP_0 jm_getVelocityXBasicDecimalP :jm_getVelocityYBasicDecimalP jm_getVelocityYBasicDecimalP :jm_getVelocityYBasicDecimalP_0 jm_getVelocityYBasicDecimalP :jm_getVelocityZBasicDecimalP jm_getVelocityZBasicDecimalP :jm_getVelocityZBasicDecimalP_0 jm_getVelocityZBasicDecimalP :jm_setVelocityWithBigDecimalAndDirection jm_setVelocityWithBigDecimalAndDirection :types_jm_setVelocityWithBigDecimalAndDirection_3 ["Any" "BasicDecimal" "Direction" "Direction" ]  :jm_setVelocityWithBigDecimalAndDirection_3 jm_setVelocityWithBigDecimalAndDirection :jm_setVelocityWithDirection jm_setVelocityWithDirection :types_jm_setVelocityWithDirection_3 ["Any" "LONG" "Direction" "Direction" ]  :jm_setVelocityWithDirection_3 jm_setVelocityWithDirection :jm_addVelocityWithBigDecimalAndDirection jm_addVelocityWithBigDecimalAndDirection :types_jm_addVelocityWithBigDecimalAndDirection_3 ["Any" "BasicDecimal" "Direction" "Direction" ]  :jm_addVelocityWithBigDecimalAndDirection_3 jm_addVelocityWithBigDecimalAndDirection :jm_addVelocityWithDirection jm_addVelocityWithDirection :types_jm_addVelocityWithDirection_3 ["Any" "LONG" "Direction" "Direction" ]  :jm_addVelocityWithDirection_3 jm_addVelocityWithDirection :jm_setVelocityWithBigDecimal jm_setVelocityWithBigDecimal :types_jm_setVelocityWithBigDecimal_3 ["Any" "BasicDecimal" "Angle" "Angle" ]  :jm_setVelocityWithBigDecimal_3 jm_setVelocityWithBigDecimal :jm_addVelocityWithBigDecimal jm_addVelocityWithBigDecimal :types_jm_addVelocityWithBigDecimal_3 ["Any" "BasicDecimal" "Angle" "Angle" ]  :jm_addVelocityWithBigDecimal_3 jm_addVelocityWithBigDecimal :jm_setVelocity jm_setVelocity :types_jm_setVelocity_3 ["Any" "LONG" "Angle" "Angle" ]  :jm_setVelocity_3 jm_setVelocity :jm_addVelocity jm_addVelocity :types_jm_addVelocity_3 ["Any" "LONG" "Angle" "Angle" ]  :jm_addVelocity_3 jm_addVelocity :jm_setVelocityi jm_setVelocityi :jm_setVelocityi_3 jm_setVelocityi :jm_addVelocityi jm_addVelocityi :jm_addVelocityi_3 jm_addVelocityi :jm_toString jm_toString :jm_toString_0 jm_toString})


