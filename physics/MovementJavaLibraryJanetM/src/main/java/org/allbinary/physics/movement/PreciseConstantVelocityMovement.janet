# Generated Code Do Not Modify
# package org.allbinary.physics.movement

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MathUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/MathUtil" "jm_getInstance" args))
(defn- ScaleFactorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/ScaleFactorFactory" "jm_getInstance" args))
(import ./BasicConstantVelocityMovement :as BasicConstantVelocityMovement)

# Java class PreciseConstantVelocityMovement
(var jproto nil)
(var jnew_2 nil)
(var jm_init nil)
(var jm_process nil)

    
(set jnew_2 (fn jnew_2 [_basicDecimal _velocityProperties]
    (var this (JR/constructorTable @{:jclass "PreciseConstantVelocityMovement" :jname "org.allbinary.physics.movement.PreciseConstantVelocityMovement" :f_accumulatedX 0 :f_accumulatedY 0 :f_accumulatedZ 0 :f_factorValue 0} jproto))
        (JR/initReceiver this BasicConstantVelocityMovement/jproto BasicConstantVelocityMovement/jnew_2 _basicDecimal _velocityProperties)
    
    
    
    (put this :f_factorValue ((ScaleFactorFactory/jm_getInstance) :f_DEFAULT_SCALE_VALUE))
    this))
    
(set jm_init (fn jm_init [this _speedBasicDecimal _angle _otherAngle]
    nil))
    
(set jm_process (fn jm_process [this _layer]
        (var _mathUtil (MathUtil/jm_getInstance))
        (var _velocityProperties (JR/invoke this :jm_getVelocityProperties))
        (set (this :f_accumulatedX) (JR/i32 (+ (this :f_accumulatedX) (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityXBasicDecimalP) :jm_getUnscaled))))
        (set (this :f_accumulatedY) (JR/i32 (+ (this :f_accumulatedY) (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityYBasicDecimalP) :jm_getUnscaled))))
        (set (this :f_accumulatedZ) (JR/i32 (+ (this :f_accumulatedZ) (JR/invoke (JR/invoke _velocityProperties :jm_getVelocityZBasicDecimalP) :jm_getUnscaled))))
        (JR/invoke _layer :jm_moveDXYZ (JR/idiv (this :f_accumulatedX) (this :f_factorValue)) (JR/idiv (this :f_accumulatedY) (this :f_factorValue)) (JR/idiv (this :f_accumulatedZ) (this :f_factorValue)))
        (if (> (JR/invoke _mathUtil :jm_abs (this :f_accumulatedX)) (this :f_factorValue))
            (do
            (set (this :f_accumulatedX) 0)))
        (if (> (JR/invoke _mathUtil :jm_abs (this :f_accumulatedY)) (this :f_factorValue))
            (do
            (set (this :f_accumulatedY) 0)))
        (if (> (JR/invoke _mathUtil :jm_abs (this :f_accumulatedZ)) (this :f_factorValue))
            (do
            (set (this :f_accumulatedZ) 0)))))

(set jproto (table/setproto @{:java-type "PreciseConstantVelocityMovement" :java-interfaces [] :jm_init jm_init :types_jm_init_3 ["Any" "BasicDecimal" "INT" "INT" ]  :jm_init_3 jm_init :jm_process jm_process :types_jm_process_1 ["Any" "AllBinaryGameLayer" ]  :jm_process_1 jm_process} BasicConstantVelocityMovement/jproto))


