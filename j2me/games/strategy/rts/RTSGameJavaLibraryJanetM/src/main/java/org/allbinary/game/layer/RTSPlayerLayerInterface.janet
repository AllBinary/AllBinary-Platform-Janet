# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
(import ../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHudCompositeInterface :as GameNotificationHudCompositeInterface)
(import ../../../../org/allbinary/game/input/BuildMenuCompositeInterface :as BuildMenuCompositeInterface)
(import ../../../../org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface :as DestroyedEventListenerInterface)
(import ../../../../org/allbinary/game/input/PlayerGameInputCompositeInterface :as PlayerGameInputCompositeInterface)
(import ../../../../org/allbinary/game/tick/TickableInterface :as TickableInterface)
(import ./PathFindingLayerInterface :as PathFindingLayerInterface)

# Java class RTSPlayerLayerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getCapital nil)
(var jm_getRTSFormInput nil)
(var jm_add nil)
(var jm_getPlayerOwnedRTSLayers nil)
(var jm_implmentsArtificialIntelligenceCompositeInterface nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSPlayerLayerInterface"} jproto))
    this))

    
(set jm_getCapital (fn jm_getCapital [this]
    (error (JR/newException "AbstractMethodError" "getCapital"))))
    
(set jm_getRTSFormInput (fn jm_getRTSFormInput [this]
    (error (JR/newException "AbstractMethodError" "getRTSFormInput"))))
    
(set jm_add (fn jm_add [this _sound]
    (error (JR/newException "AbstractMethodError" "add"))))
    
(set jm_getPlayerOwnedRTSLayers (fn jm_getPlayerOwnedRTSLayers [this]
    (error (JR/newException "AbstractMethodError" "getPlayerOwnedRTSLayers"))))
    
(set jm_implmentsArtificialIntelligenceCompositeInterface (fn jm_implmentsArtificialIntelligenceCompositeInterface [this]
    (error (JR/newException "AbstractMethodError" "implmentsArtificialIntelligenceCompositeInterface"))))

(set jproto @{:jm_getCapital jm_getCapital :jm_getRTSFormInput jm_getRTSFormInput :jm_add jm_add :jm_getPlayerOwnedRTSLayers jm_getPlayerOwnedRTSLayers :jm_implmentsArtificialIntelligenceCompositeInterface jm_implmentsArtificialIntelligenceCompositeInterface})


