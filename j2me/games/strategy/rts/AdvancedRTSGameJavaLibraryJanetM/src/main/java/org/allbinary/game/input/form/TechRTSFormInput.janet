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
# package org.allbinary.game.input.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- RTSGameStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSGameStrings" "jm_getInstance" args))
(defn- TechEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/rts/technology/event/TechEventHandler" "jm_getInstance" args))
(defn- BuildingSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/BuildingSound" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- GameNotificationEvent/jnew_5 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" "jnew_5" args))
(defn- GameNotificationEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- AllBinaryEventObject/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject" "jnew_1" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- ErrorSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/ErrorSound" "jm_getInstance" args))
(import ./RTSFormInput :as RTSFormInput)

# Java class TechRTSFormInput
(var jproto nil)
(var jnew_1 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_processGameSpecific nil)

    
(set jnew_1 (fn jnew_1 [_groupInterface]
    (var this (table/setproto @{:jclass "TechRTSFormInput" :f_EVENT nil :f_noMoneyGameNotificationEvent nil} jproto))
    (put this :f_EVENT (AllBinaryEventObject/jnew_1 this))
    
        (JR/superInit this (RTSFormInput/jnew_1 _groupInterface))
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (set (this :f_noMoneyGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_NO_MONEY) (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get RTSFormInput/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (:jm_setBasicColorP (this :f_noMoneyGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))))
    
(set jm_processGameSpecific (fn jm_processGameSpecific [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex]
        ((get RTSFormInput/jproto :jm_process) this _layerManager)
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _stringMaker (StringMaker/jnew_0))
        (var _technologyRTSInterfaceImageItem _item)
        (var _rtsInterface (:jm_getRtsInterface _technologyRTSInterfaceImageItem))
        (JR/className (this :f_logUtil))
        (if (:jm_isUpgradeable _rtsInterface)
            (do
            (var _cost (:jm_getUpgradeCost _rtsInterface))
            (var _capital (:jm_getCapital _rtsPlayerLayerInterface))
            (:jm_delete _stringMaker 0 (:jm_length _stringMaker))
            (JR/className (this :f_logUtil))
            (if (<= _cost (:jm_getTotalMoney _capital))
                (do
                (:jm_add _rtsPlayerLayerInterface (BuildingSound/jm_getInstance))
                (:jm_removeMoney _capital _cost)
                (:jm_upgrade _rtsInterface)
                (:jm_update _technologyRTSInterfaceImageItem)
                (:jm_fireEvent (TechEventHandler/jm_getInstance) (this :f_EVENT)))
                (do
                (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
                (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                    (do
                    (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_noMoneyGameNotificationEvent))))))))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_processGameSpecific jm_processGameSpecific} RTSFormInput/jproto))


