# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- RTSGameStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/RTSGameStrings" "jm_getInstance" args))
(defn- WorkWaypoint/jstatic_ID [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/waypoint/WorkWaypoint" "jstatic_ID" args))
(defn- BuildingSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/BuildingSound" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- GameNotificationEvent/jnew_5 [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEvent" "jnew_5" args))
(defn- GameNotificationEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- Layer/jstatic_ID [& args] (JR/call jfile "../../../../../org/allbinary/layer/Layer" "jstatic_ID" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- ErrorSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/ErrorSound" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)
(import ./RTSFormInput :as RTSFormInput)
(defn- AssignWaypointsUtil/jm_getInstance [& args] (JR/call jfile "./AssignWaypointsUtil" "jm_getInstance" args))
(defn- PlayersSingletonFactory/jstatic_total [& args] (JR/call jfile "./PlayersSingletonFactory" "jstatic_total" args))

# Java class UnitRTSFormInput
(var jproto nil)
(var jcell_DECAL_ID :jnone)
(var jstatic_DECAL_ID nil)
(var jsetstatic_DECAL_ID nil)
(var jnew_1 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_processGameSpecific nil)
(var jm_attemptBuild nil)

(set jstatic_DECAL_ID (fn jstatic_DECAL_ID []
  (when (= jcell_DECAL_ID :jnone) (set jcell_DECAL_ID (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 23)))
  jcell_DECAL_ID))
(set jsetstatic_DECAL_ID (fn jsetstatic_DECAL_ID [value] (set jcell_DECAL_ID value)))

    
(set jnew_1 (fn jnew_1 [_groupInterface]
    (var this (table/setproto @{:jclass "UnitRTSFormInput" :f_noMoneyGameNotificationEvent nil :f_newUnitGameNotificationEvent nil} jproto))
    
    
        (JR/superInit this (RTSFormInput/jnew_1 _groupInterface))
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (set (this :f_noMoneyGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_NO_MONEY) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (set (this :f_newUnitGameNotificationEvent) (GameNotificationEvent/jnew_5 this ((RTSGameStrings/jm_getInstance) :f_NEW_UNIT) (:jm_getAt _smallIntegerSingletonFactory 2) (_basicColorFactory :f_WHITE) ((BooleanFactory/jm_getInstance) :f_FALSE)))
        (JR/className (:jm_getHashtable this))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get RTSFormInput/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (:jm_setBasicColorP (this :f_noMoneyGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))
        (:jm_setBasicColorP (this :f_newUnitGameNotificationEvent) (:jm_getForegroundBasicColor _geographicMapInterface))))
    
(set jm_processGameSpecific (fn jm_processGameSpecific [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex]
        ((get RTSFormInput/jproto :jm_process) this _layerManager)
        (var _associatedRtsLayer2 _associatedRtsLayer)
        (var _geographicMapCellPositionArea (_associatedRtsLayer2 :f_geographicMapCellPositionAreaBase))
        (var _geographicMapCellPosition (:jm_getNextSurroundingGeographicMapCellPosition _geographicMapCellPositionArea))
        (JR/className (:jm_getHashtable this))
        (JR/className (:jm_getHashtable this))
        (if (= ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (do
            (set ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (:jm_getInstance this _layerManager _item _geographicMapCellPosition)))
            (do
            (var _selectedCellPoint (:jm_getPoint _geographicMapCellPosition))
            (var _positionedLayer ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
            (:jm_setPosition _positionedLayer (:jm_getX _selectedCellPoint) (:jm_getY _selectedCellPoint) (:jm_getZP _positionedLayer))
            (var _geographicMapCompositeInterface (_positionedLayer :f_allBinaryGameLayerManagerP))
            (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
            (JR/className (_positionedLayer :f_geographicMapCellPositionAreaBase))))
        (var _cellPoint (:jm_getMidPoint _geographicMapCellPosition))
        (var _rtsLayer ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
        (:jm_setPosition _rtsLayer (JR/i32 (- (:jm_getX _cellPoint) (:jm_getHalfWidth _rtsLayer))) (JR/i32 (- (:jm_getY _cellPoint) (:jm_getHalfHeight _rtsLayer))) (:jm_getZP _rtsLayer))
        (:jm_attemptBuild this _associatedRtsLayer2 _rtsPlayerLayerInterface _layerManager _rtsLayer _itemIndex)))
    
(set jm_attemptBuild (fn jm_attemptBuild [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex]
        (var _cost (:jm_getCost _layerInterface))
        (var _capital (:jm_getCapital _rtsPlayerLayerInterface))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "Trying to Build: ")
        (:jm_append _stringBuffer (:jm_getName _layerInterface))
        (:jm_append _stringBuffer " for: $")
        (:jm_appendint _stringBuffer _cost)
        (:jm_append _stringBuffer " with ")
        (:jm_appendint _stringBuffer (:jm_getTotalMoney _capital))
        (JR/className (this :f_logUtil))
        (if (<= _cost (:jm_getTotalMoney _capital))
            (do
            (:jm_construct _layerInterface _rtsPlayerLayerInterface)
            (set ((this :f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer/jm_getNullInstance))
            (:jm_add _rtsPlayerLayerInterface (BuildingSound/jm_getInstance))
            (:jm_removeMoney _capital _cost)
            (:jm_set (AssignWaypointsUtil/jm_getInstance) _layerInterface _associatedRtsLayer)
            (:jm_appendAt _layerManager _layerInterface (PlayersSingletonFactory/jstatic_total))
            (var _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
            (var _advancedPlayerOwnedRTSLayers (:jm_getAdvancedPlayerOwnedRTSLayers _advancedRTSPlayerLayerInterface))
            (:jm_addUnit _advancedPlayerOwnedRTSLayers _layerInterface)
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_newUnitGameNotificationEvent)))))
            (do
            (:jm_add _rtsPlayerLayerInterface (ErrorSound/jm_getInstance))
            (if (not (:jm_implmentsArtificialIntelligenceCompositeInterface _rtsPlayerLayerInterface))
                (do
                (:jm_fireEvent (GameNotificationEventHandler/jm_getInstance) (this :f_noMoneyGameNotificationEvent))))))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_processGameSpecific jm_processGameSpecific :jm_attemptBuild jm_attemptBuild} RTSFormInput/jproto))


