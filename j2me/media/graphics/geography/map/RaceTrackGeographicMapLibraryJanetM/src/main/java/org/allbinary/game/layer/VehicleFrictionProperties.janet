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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/game/physics/FrictionProperties :as FrictionProperties)
(defn- FrictionData/jm_getFrictionDenominator [& args] (JR/call jfile "../../../../org/allbinary/game/physics/friction/FrictionData" "jm_getFrictionDenominator" args))

# Java class VehicleFrictionProperties
(var jproto nil)
(var jnew_4 nil)
(var jm_getTireFrictionNominator nil)
(var jm_getBrakeFrictionNominator nil)
(var jm_getAirFrictionNominator nil)
(var jm_getCrashFrictionNominator nil)

    
(set jnew_4 (fn jnew_4 [_tireFriction _brakeFriction _airFriction _crashFriction]
    (var this (table/setproto @{:jclass "VehicleFrictionProperties" :f_TIRE_FRICTION_NOMINATOR 0 :f_BRAKE_FRICTION_NOMINATOR 0 :f_AIR_FRICTION_NOMINATOR 0 :f_CRASH_FRICTION_NOMINATOR 0} jproto))
    
    
    
    
    (JR/superInit this (FrictionProperties/jnew_0))
        (set (this :f_TIRE_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _tireFriction)))
        (set (this :f_BRAKE_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _brakeFriction)))
        (set (this :f_AIR_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _airFriction)))
        (set (this :f_CRASH_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _crashFriction)))
    this))
    
(set jm_getTireFrictionNominator (fn jm_getTireFrictionNominator [this]
    (label jreturn
        (return jreturn (this :f_TIRE_FRICTION_NOMINATOR)))))
    
(set jm_getBrakeFrictionNominator (fn jm_getBrakeFrictionNominator [this]
    (label jreturn
        (return jreturn (this :f_BRAKE_FRICTION_NOMINATOR)))))
    
(set jm_getAirFrictionNominator (fn jm_getAirFrictionNominator [this]
    (label jreturn
        (return jreturn (this :f_AIR_FRICTION_NOMINATOR)))))
    
(set jm_getCrashFrictionNominator (fn jm_getCrashFrictionNominator [this]
    (label jreturn
        (return jreturn (this :f_CRASH_FRICTION_NOMINATOR)))))

(set jproto (table/setproto @{:jm_getTireFrictionNominator jm_getTireFrictionNominator :jm_getBrakeFrictionNominator jm_getBrakeFrictionNominator :jm_getAirFrictionNominator jm_getAirFrictionNominator :jm_getCrashFrictionNominator jm_getCrashFrictionNominator} FrictionProperties/jproto))


