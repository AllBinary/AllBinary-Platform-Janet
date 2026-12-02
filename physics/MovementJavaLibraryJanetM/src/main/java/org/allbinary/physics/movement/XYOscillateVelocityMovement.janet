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
(defn- VelocityProperties/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/game/physics/velocity/VelocityProperties" "jnew_2" args))
(import ./BasicConstantVelocityMovement :as BasicConstantVelocityMovement)

# Java class XYOscillateVelocityMovement
(var jproto nil)
(var jnew_3 nil)
(var jm_process nil)

    
(set jnew_3 (fn jnew_3 [_speedBasicDecimal _oscillateMin _oscillateMax]
    (var this (JR/constructorTable @{:jclass "XYOscillateVelocityMovement" :jname "org.allbinary.physics.movement.XYOscillateVelocityMovement" :f_oscillateMin 0 :f_oscillateMax 0 :f_oscillate 0 :f_oscillatePositive false} jproto))
        (JR/initReceiver this BasicConstantVelocityMovement/jproto BasicConstantVelocityMovement/jnew_2 _speedBasicDecimal (VelocityProperties/jnew_2 (JR/i32 (JR/invoke _speedBasicDecimal :jm_getUnscaled)) (JR/i32 (JR/invoke _speedBasicDecimal :jm_getUnscaled))))
    
    
    
    
        (set (this :f_oscillateMin) _oscillateMin)
        (set (this :f_oscillateMax) _oscillateMax)
    this))
    
(set jm_process (fn jm_process [this _layer]
        (JR/invokeFrom BasicConstantVelocityMovement/jproto this :jm_process _layer)
        (if (< (this :f_oscillate) (this :f_oscillateMin))
            (do
            (set (this :f_oscillatePositive) true)
            (JR/invoke (JR/invoke (JR/invoke this :jm_getVelocityProperties) :jm_getVelocityYBasicDecimalP) :jm_addint 3000))
            (if (> (this :f_oscillate) (this :f_oscillateMax))
            (do
            (set (this :f_oscillatePositive) false)
            (JR/invoke (JR/invoke (JR/invoke this :jm_getVelocityProperties) :jm_getVelocityYBasicDecimalP) :jm_subtractint 3000))))
        (if (this :f_oscillatePositive)
            (do
            (set (this :f_oscillate) (JR/i32 (+ (this :f_oscillate) 1)))
            (JR/invoke (JR/invoke (JR/invoke this :jm_getVelocityProperties) :jm_getVelocityXBasicDecimalP) :jm_addint 5000))
            (do
            (set (this :f_oscillate) (JR/i32 (- (this :f_oscillate) 1)))
            (JR/invoke (JR/invoke (JR/invoke this :jm_getVelocityProperties) :jm_getVelocityXBasicDecimalP) :jm_subtractint 5000)))))

(set jproto (table/setproto @{:java-type "XYOscillateVelocityMovement" :java-interfaces [] :jm_process jm_process :types_jm_process_1 ["Any" "AllBinaryGameLayer" ]  :jm_process_1 jm_process} BasicConstantVelocityMovement/jproto))


