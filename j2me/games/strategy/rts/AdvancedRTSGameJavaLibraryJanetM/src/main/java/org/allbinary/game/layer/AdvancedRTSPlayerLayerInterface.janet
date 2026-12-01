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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./RTSPlayerLayerInterface :as RTSPlayerLayerInterface)

# Java class AdvancedRTSPlayerLayerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getAdvancedPlayerOwnedRTSLayers nil)
(var jm_isLocalPlayer nil)
(var jm_getGameType nil)
(var jm_getDecalBasicColor nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "AdvancedRTSPlayerLayerInterface"} jproto))
    this))

    
(set jm_getAdvancedPlayerOwnedRTSLayers (fn jm_getAdvancedPlayerOwnedRTSLayers [this]
    (error (JR/newException "AbstractMethodError" "getAdvancedPlayerOwnedRTSLayers"))))
    
(set jm_isLocalPlayer (fn jm_isLocalPlayer [this]
    (error (JR/newException "AbstractMethodError" "isLocalPlayer"))))
    
(set jm_getGameType (fn jm_getGameType [this]
    (error (JR/newException "AbstractMethodError" "getGameType"))))
    
(set jm_getDecalBasicColor (fn jm_getDecalBasicColor [this]
    (error (JR/newException "AbstractMethodError" "getDecalBasicColor"))))

(set jproto @{:jm_getAdvancedPlayerOwnedRTSLayers jm_getAdvancedPlayerOwnedRTSLayers :jm_isLocalPlayer jm_isLocalPlayer :jm_getGameType jm_getGameType :jm_getDecalBasicColor jm_getDecalBasicColor})


