# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.behavior.topview

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/physics/FrictionProperties :as FrictionProperties)
(defn- FrictionData/jm_getFrictionDenominator [& args] (JR/call jfile "../../../../../org/allbinary/game/physics/friction/FrictionData" "jm_getFrictionDenominator" args))

# Java class CharacterFrictionProperties
(var jproto nil)
(var jnew_3 nil)
(var jm_getWATER_FRICTION_NOMINATOR nil)
(var jm_getAIR_FRICTION_NOMINATOR nil)
(var jm_getCOLLISION_FRICTION_NOMINATOR nil)

    
(set jnew_3 (fn jnew_3 [_airFriction _waterFriction _collisionFriction]
    (var this (table/setproto @{:jclass "CharacterFrictionProperties" :f_WATER_FRICTION_NOMINATOR 0 :f_AIR_FRICTION_NOMINATOR 0 :f_COLLISION_FRICTION_NOMINATOR 0} jproto))
    
    
    
    (JR/superInit this (FrictionProperties/jnew_0))
        (set (this :f_AIR_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _airFriction)))
        (set (this :f_COLLISION_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _collisionFriction)))
        (set (this :f_WATER_FRICTION_NOMINATOR) (JR/i32 (- (FrictionData/jm_getFrictionDenominator) _waterFriction)))
    this))
    
(set jm_getWATER_FRICTION_NOMINATOR (fn jm_getWATER_FRICTION_NOMINATOR [this]
    (label jreturn
        (return jreturn (this :f_WATER_FRICTION_NOMINATOR)))))
    
(set jm_getAIR_FRICTION_NOMINATOR (fn jm_getAIR_FRICTION_NOMINATOR [this]
    (label jreturn
        (return jreturn (this :f_AIR_FRICTION_NOMINATOR)))))
    
(set jm_getCOLLISION_FRICTION_NOMINATOR (fn jm_getCOLLISION_FRICTION_NOMINATOR [this]
    (label jreturn
        (return jreturn (this :f_COLLISION_FRICTION_NOMINATOR)))))

(set jproto (table/setproto @{:jm_getWATER_FRICTION_NOMINATOR jm_getWATER_FRICTION_NOMINATOR :jm_getAIR_FRICTION_NOMINATOR jm_getAIR_FRICTION_NOMINATOR :jm_getCOLLISION_FRICTION_NOMINATOR jm_getCOLLISION_FRICTION_NOMINATOR} FrictionProperties/jproto))


