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

# Java class VehicleProperties
(var jproto nil)
(var jnew_2 nil)
(var jm_getVehicleFrictionProperties nil)
(var jm_setVehicleFrictionProperties nil)
(var jm_getVelocityProperties nil)

    
(set jnew_2 (fn jnew_2 [_velocityProperties _vehicleFrictionProperties]
    (var this (table/setproto @{:jclass "VehicleProperties" :f_velocityProperties nil :f_vehicleFrictionProperties nil} jproto))
    
    
        (set (this :f_velocityProperties) _velocityProperties)
        (set (this :f_vehicleFrictionProperties) _vehicleFrictionProperties)
    this))
    
(set jm_getVehicleFrictionProperties (fn jm_getVehicleFrictionProperties [this]
    (label jreturn
        (return jreturn (this :f_vehicleFrictionProperties)))))
    
(set jm_setVehicleFrictionProperties (fn jm_setVehicleFrictionProperties [this _vehicleFrictionProperties]
        (set (this :f_vehicleFrictionProperties) _vehicleFrictionProperties)))
    
(set jm_getVelocityProperties (fn jm_getVelocityProperties [this]
    (label jreturn
        (return jreturn (this :f_velocityProperties)))))

(set jproto @{:jm_getVehicleFrictionProperties jm_getVehicleFrictionProperties :jm_setVehicleFrictionProperties jm_setVehicleFrictionProperties :jm_getVelocityProperties jm_getVelocityProperties})


