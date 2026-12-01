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
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- FrictionData/jm_getFrictionDenominator [& args] (JR/call jfile "../../../../../../../org/allbinary/game/physics/friction/FrictionData" "jm_getFrictionDenominator" args))

# Java class RaceTrackFrictionProperties
(var jproto nil)
(var jnew_2 nil)
(var jm_getRoadFrictionNominator nil)
(var jm_getGroundFrictionNominator nil)

    
(set jnew_2 (fn jnew_2 [_roadFriction _groundFriction]
    (var this (table/setproto @{:jclass "RaceTrackFrictionProperties" :f_ROAD_FRICTION_NOMINATOR 0 :f_GROUND_FRICTION_NOMINATOR 0} jproto))
    
    
        (set (this :f_ROAD_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _roadFriction)))
        (set (this :f_GROUND_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _groundFriction)))
    this))
    
(set jm_getRoadFrictionNominator (fn jm_getRoadFrictionNominator [this]
    (label jreturn
        (return jreturn (this :f_ROAD_FRICTION_NOMINATOR)))))
    
(set jm_getGroundFrictionNominator (fn jm_getGroundFrictionNominator [this]
    (label jreturn
        (return jreturn (this :f_GROUND_FRICTION_NOMINATOR)))))

(set jproto @{:jm_getRoadFrictionNominator jm_getRoadFrictionNominator :jm_getGroundFrictionNominator jm_getGroundFrictionNominator})


