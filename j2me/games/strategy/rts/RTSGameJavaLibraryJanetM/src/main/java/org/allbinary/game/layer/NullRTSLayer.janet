# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
(defn- NullRTSFormInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" "jm_getInstance" args))
(import ./NullPathFindingLayer :as NullPathFindingLayer)

# Java class NullRTSLayer
(var jproto nil)
(var jcell_NULL_RTS_LAYER :jnone)
(var jstatic_NULL_RTS_LAYER nil)
(var jsetstatic_NULL_RTS_LAYER nil)
(var jnew_0 nil)
(var jm_getName nil)
(var jm_processInput nil)
(var jm_initInputProcessors nil)
(var jm_getGameNotificationHud nil)
(var jm_getCurrentScrollSelectionForm nil)
(var jm_setCurrentScrollSelectionForm nil)
(var jm_getBuildingScrollSelectionForm nil)
(var jm_getPlayerGameInput nil)
(var jm_onEvent nil)
(var jm_onDestroyed nil)
(var jm_processTick nil)
(var jm_getCapital nil)
(var jm_getRTSFormInput nil)
(var jm_add nil)
(var jm_getPlayerOwnedRTSLayers nil)
(var jm_implmentsArtificialIntelligenceCompositeInterface nil)

(set jstatic_NULL_RTS_LAYER (fn jstatic_NULL_RTS_LAYER []
  (when (= jcell_NULL_RTS_LAYER :jnone) (set jcell_NULL_RTS_LAYER (jnew_0)))
  jcell_NULL_RTS_LAYER))
(set jsetstatic_NULL_RTS_LAYER (fn jsetstatic_NULL_RTS_LAYER [value] (set jcell_NULL_RTS_LAYER value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "NullRTSLayer"} jproto))
    (JR/superInit this (NullPathFindingLayer/jnew_0))
    this))

    
(set jm_getName (fn jm_getName [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_processInput (fn jm_processInput [this _layerManager]
        (error (JR/newException "RuntimeException"))))
    
(set jm_initInputProcessors (fn jm_initInputProcessors [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getGameNotificationHud (fn jm_getGameNotificationHud [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getCurrentScrollSelectionForm (fn jm_getCurrentScrollSelectionForm [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setCurrentScrollSelectionForm (fn jm_setCurrentScrollSelectionForm [this _currentScrollSelectionForm]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getBuildingScrollSelectionForm (fn jm_getBuildingScrollSelectionForm [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getPlayerGameInput (fn jm_getPlayerGameInput [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (error (JR/newException "RuntimeException"))))
    
(set jm_onDestroyed (fn jm_onDestroyed [this _destroyedEvent]
        (error (JR/newException "RuntimeException"))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getCapital (fn jm_getCapital [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getRTSFormInput (fn jm_getRTSFormInput [this]
    (label jreturn
        (return jreturn (NullRTSFormInputFactory/jm_getInstance)))))
    
(set jm_add (fn jm_add [this _sound]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getPlayerOwnedRTSLayers (fn jm_getPlayerOwnedRTSLayers [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_implmentsArtificialIntelligenceCompositeInterface (fn jm_implmentsArtificialIntelligenceCompositeInterface [this]
        (error (JR/newException "RuntimeException"))))

(set jproto (table/setproto @{:jm_getName jm_getName :jm_processInput jm_processInput :jm_initInputProcessors jm_initInputProcessors :jm_getGameNotificationHud jm_getGameNotificationHud :jm_getCurrentScrollSelectionForm jm_getCurrentScrollSelectionForm :jm_setCurrentScrollSelectionForm jm_setCurrentScrollSelectionForm :jm_getBuildingScrollSelectionForm jm_getBuildingScrollSelectionForm :jm_getPlayerGameInput jm_getPlayerGameInput :jm_onEvent jm_onEvent :jm_onDestroyed jm_onDestroyed :jm_processTick jm_processTick :jm_getCapital jm_getCapital :jm_getRTSFormInput jm_getRTSFormInput :jm_add jm_add :jm_getPlayerOwnedRTSLayers jm_getPlayerOwnedRTSLayers :jm_implmentsArtificialIntelligenceCompositeInterface jm_implmentsArtificialIntelligenceCompositeInterface} NullPathFindingLayer/jproto))


