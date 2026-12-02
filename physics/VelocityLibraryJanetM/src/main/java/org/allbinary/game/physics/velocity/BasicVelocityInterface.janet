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

# Java class BasicVelocityInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getVelocityXBasicDecimalP nil)
(var jm_getVelocityYBasicDecimalP nil)
(var jm_zero nil)
(var jm_setVelocityWithBigDecimalAndDirection nil)
(var jm_addVelocityWithBigDecimalAndDirection nil)
(var jm_setVelocityWithDirection nil)
(var jm_addVelocityWithDirection nil)
(var jm_setVelocityWithBigDecimal nil)
(var jm_addVelocityWithBigDecimal nil)
(var jm_setVelocity nil)
(var jm_addVelocity nil)
(var jm_addVelocityi nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BasicVelocityInterface" :jname "org.allbinary.game.physics.velocity.BasicVelocityInterface"} jproto))
    this))

    
(set jm_getVelocityXBasicDecimalP (fn jm_getVelocityXBasicDecimalP [this]
    (error (JR/newException "AbstractMethodError" "getVelocityXBasicDecimalP"))))
    
(set jm_getVelocityYBasicDecimalP (fn jm_getVelocityYBasicDecimalP [this]
    (error (JR/newException "AbstractMethodError" "getVelocityYBasicDecimalP"))))
    
(set jm_zero (fn jm_zero [this]
    (error (JR/newException "AbstractMethodError" "zero"))))
    
(set jm_setVelocityWithBigDecimalAndDirection (fn jm_setVelocityWithBigDecimalAndDirection [this _magnitudeBasicDecimal _direction _otherDirection]
    (error (JR/newException "AbstractMethodError" "setVelocityWithBigDecimalAndDirection"))))
    
(set jm_addVelocityWithBigDecimalAndDirection (fn jm_addVelocityWithBigDecimalAndDirection [this _magnitudeBasicDecimal _direction _otherDirection]
    (error (JR/newException "AbstractMethodError" "addVelocityWithBigDecimalAndDirection"))))
    
(set jm_setVelocityWithDirection (fn jm_setVelocityWithDirection [this _magnitude _direction _otherDirection]
    (error (JR/newException "AbstractMethodError" "setVelocityWithDirection"))))
    
(set jm_addVelocityWithDirection (fn jm_addVelocityWithDirection [this _magnitude _direction _otherDirection]
    (error (JR/newException "AbstractMethodError" "addVelocityWithDirection"))))
    
(set jm_setVelocityWithBigDecimal (fn jm_setVelocityWithBigDecimal [this _magnitudeBasicDecimal _angle _otherAngle]
    (error (JR/newException "AbstractMethodError" "setVelocityWithBigDecimal"))))
    
(set jm_addVelocityWithBigDecimal (fn jm_addVelocityWithBigDecimal [this _magnitudeBasicDecimal _angle _otherAngle]
    (error (JR/newException "AbstractMethodError" "addVelocityWithBigDecimal"))))
    
(set jm_setVelocity (fn jm_setVelocity [this _magnitude _angle _otherAngle]
    (error (JR/newException "AbstractMethodError" "setVelocity"))))
    
(set jm_addVelocity (fn jm_addVelocity [this _magnitude _angle _otherAngle]
    (error (JR/newException "AbstractMethodError" "addVelocity"))))
    
(set jm_addVelocityi (fn jm_addVelocityi [this _magnitude _angle _otherAngle]
    (error (JR/newException "AbstractMethodError" "addVelocityi"))))

(set jproto @{:java-type "BasicVelocityInterface" :java-interfaces [] :jm_getVelocityXBasicDecimalP jm_getVelocityXBasicDecimalP :jm_getVelocityXBasicDecimalP_0 jm_getVelocityXBasicDecimalP :jm_getVelocityYBasicDecimalP jm_getVelocityYBasicDecimalP :jm_getVelocityYBasicDecimalP_0 jm_getVelocityYBasicDecimalP :jm_zero jm_zero :jm_zero_0 jm_zero :jm_setVelocityWithBigDecimalAndDirection jm_setVelocityWithBigDecimalAndDirection :types_jm_setVelocityWithBigDecimalAndDirection_3 ["Any" "BasicDecimal" "Direction" "Direction" ]  :jm_setVelocityWithBigDecimalAndDirection_3 jm_setVelocityWithBigDecimalAndDirection :jm_addVelocityWithBigDecimalAndDirection jm_addVelocityWithBigDecimalAndDirection :types_jm_addVelocityWithBigDecimalAndDirection_3 ["Any" "BasicDecimal" "Direction" "Direction" ]  :jm_addVelocityWithBigDecimalAndDirection_3 jm_addVelocityWithBigDecimalAndDirection :jm_setVelocityWithDirection jm_setVelocityWithDirection :types_jm_setVelocityWithDirection_3 ["Any" "LONG" "Direction" "Direction" ]  :jm_setVelocityWithDirection_3 jm_setVelocityWithDirection :jm_addVelocityWithDirection jm_addVelocityWithDirection :types_jm_addVelocityWithDirection_3 ["Any" "LONG" "Direction" "Direction" ]  :jm_addVelocityWithDirection_3 jm_addVelocityWithDirection :jm_setVelocityWithBigDecimal jm_setVelocityWithBigDecimal :types_jm_setVelocityWithBigDecimal_3 ["Any" "BasicDecimal" "Angle" "Angle" ]  :jm_setVelocityWithBigDecimal_3 jm_setVelocityWithBigDecimal :jm_addVelocityWithBigDecimal jm_addVelocityWithBigDecimal :types_jm_addVelocityWithBigDecimal_3 ["Any" "BasicDecimal" "Angle" "Angle" ]  :jm_addVelocityWithBigDecimal_3 jm_addVelocityWithBigDecimal :jm_setVelocity jm_setVelocity :types_jm_setVelocity_3 ["Any" "LONG" "Angle" "Angle" ]  :jm_setVelocity_3 jm_setVelocity :jm_addVelocity jm_addVelocity :types_jm_addVelocity_3 ["Any" "LONG" "Angle" "Angle" ]  :jm_addVelocity_3 jm_addVelocity :jm_addVelocityi jm_addVelocityi :jm_addVelocityi_3 jm_addVelocityi})


