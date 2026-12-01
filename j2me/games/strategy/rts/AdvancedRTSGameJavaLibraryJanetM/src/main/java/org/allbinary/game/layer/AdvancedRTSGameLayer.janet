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
(defn- Canvas/jstatic_RIGHT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_RIGHT" args))
(defn- Canvas/jstatic_LEFT [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Canvas" "jstatic_LEFT" args))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- NullIndexedAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullIndexedAnimationFactory" "jm_getFactoryInstance" args))
(defn- DirectionFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/direction/DirectionFactory" "jm_getInstance" args))
(defn- GameTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/GameTypeFactory" "jm_getInstance" args))
(defn- DestroyedEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/combat/destroy/event/DestroyedEventHandler" "jm_getInstance" args))
(defn- Health/jstatic_NULL_HEALTH [& args] (JR/call jfile "../../../../org/allbinary/game/health/Health" "jstatic_NULL_HEALTH" args))
(defn- GroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupFactory" "jm_getInstance" args))
(defn- GameKeyEventFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/event/GameKeyEventFactory" "jm_getInstance" args))
(defn- NullRTSFormInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" "jm_getInstance" args))
(defn- BuildingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/building/event/BuildingEventHandler" "jm_getInstance" args))
(defn- Waypoint2LogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/Waypoint2LogHelper" "jm_getInstance" args))
(defn- Waypoint2SelectedLogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/Waypoint2SelectedLogHelper" "jm_getInstance" args))
(defn- WaypointLogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/WaypointLogHelper" "jm_getInstance" args))
(defn- WaypointRunnableLogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper" "jm_getInstance" args))
(defn- WaypointRunnableSelectedLogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/WaypointRunnableSelectedLogHelper" "jm_getInstance" args))
(defn- WaypointSelectedLogHelper/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/waypoint/WaypointSelectedLogHelper" "jm_getInstance" args))
(defn- RemoteInfo/jstatic_REMOTE_INFO [& args] (JR/call jfile "../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" "jstatic_REMOTE_INFO" args))
(defn- NullTickable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/tick/NullTickable" "jm_getInstance" args))
(defn- TileLayerPositionIntoViewPosition/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" "jnew_0" args))
(defn- RectangleFactory/jstatic_SINGLETON [& args] (JR/call jfile "../../../../org/allbinary/graphics/RectangleFactory" "jstatic_SINGLETON" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- FrameUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/FrameUtil" "jm_getInstance" args))
(defn- GeographicMapDirectionUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil" "jm_getInstance" args))
(import ./RTSLayer :as RTSLayer)
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "./NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))
(defn- AdvancedRTSProperties/jm_createPropertiesSimulated [& args] (JR/call jfile "./AdvancedRTSProperties" "jm_createPropertiesSimulated" args))
(defn- WaypointBehaviorBase/jnew_0 [& args] (JR/call jfile "./WaypointBehaviorBase" "jnew_0" args))
(defn- RTSLayerUtil/jm_getInstance [& args] (JR/call jfile "./RTSLayerUtil" "jm_getInstance" args))

# Java class AdvancedRTSGameLayer
(var jproto nil)
(var jnew_18 nil)
(var jm_createSimulated nil)
(var jm_updateWaypointBehavior nil)
(var jm_initVisibility nil)
(var jm_construct nil)
(var jm_setDestroyed nil)
(var jm_getParentLayer nil)
(var jm_setParentLayer nil)
(var jm_getWaypointBehavior nil)
(var jm_setWaypointBehavior nil)
(var jm_getWaypointLogHelper nil)
(var jm_getWaypoint2LogHelper nil)
(var jm_getWaypointRunnableLogHelper nil)
(var jm_shouldAddWaypointFromBuilding nil)
(var jm_isWaypointListEmptyOrOnlyTargets nil)
(var jm_buildingChase nil)
(var jm_getSurroundingGeographicMapCellPositionList nil)
(var jm_setSelected nil)
(var jm_onDestroyed nil)

    
(set jm_createSimulated (fn jm_createSimulated []
    (label jreturn
        (var _nullAnimationInterfaceFactoryInterface (NullAnimationFactory/jm_getFactoryInstance))
        (var _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory/jm_getFactoryInstance))
        (return jreturn (jnew_18 (RemoteInfo/jstatic_REMOTE_INFO) (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER) (AdvancedRTSProperties/jm_createPropertiesSimulated) ((GroupFactory/jm_getInstance) :f_NULL_GROUP_ARRAY) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (Health/jstatic_NULL_HEALTH) (NullRTSFormInputFactory/jm_getInstance) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory/jm_getFactoryInstance) (RectangleFactory/jstatic_SINGLETON) 0 0 (TileLayerPositionIntoViewPosition/jnew_0))))))
    
(set jnew_18 (fn jnew_18 [_remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition]
    (var this (table/setproto @{:jclass "AdvancedRTSGameLayer" :f_shakeListener nil :f_vibration nil :f_duration 0 :f_parentLayer nil :f_waypointBehaviorBase nil} jproto))
    
    
    
    (put this :f_parentLayer (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
    (put this :f_waypointBehaviorBase (NullTickable/jm_getInstance))
        (JR/superInit this (RTSLayer/jnew_16 _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition))
        (:jm_setVisible this false)
        (:jm_setWaypointBehavior this (WaypointBehaviorBase/jnew_0))
        (set (this :f_shakeListener) (_advancedRTSProperties :f_shakeListener))
        (set (this :f_vibration) (_advancedRTSProperties :f_vibration))
        (set (this :f_duration) (_advancedRTSProperties :f_duration))
        (:jm_setParentLayer this _parentLayer)
    this))
    
(set jm_updateWaypointBehavior (fn jm_updateWaypointBehavior [this _geographicMapInterface]
        ((get RTSLayer/jproto :jm_updateWaypointBehavior) this _geographicMapInterface)
        (JR/className (:jm_getWaypoint (:jm_getWaypointBehavior this)))))
    
(set jm_initVisibility (fn jm_initVisibility [this _rtsPlayerLayerInterface]
        (var _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (if (or (:jm_isLocalPlayer _advancedRTSPlayerLayerInterface) (= (:jm_getGameType _advancedRTSPlayerLayerInterface) ((GameTypeFactory/jm_getInstance) :f_BOT)))
            (do
            (:jm_setVisible this true))
            (do
            (:jm_setVisible this false)))))
    
(set jm_construct (fn jm_construct [this _rtsPlayerLayerInterface]
        ((get RTSLayer/jproto :jm_construct) this _rtsPlayerLayerInterface)
        (:jm_initVisibility this _rtsPlayerLayerInterface)
        (:jm_addListenerInterface (BuildingEventHandler/jm_getInstance) (:jm_getWaypoint (:jm_getWaypointBehavior this)))))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        ((get RTSLayer/jproto :jm_setDestroyed) this _destroyed)
        (if (:jm_isDestroyed this)
            (do
            (:jm_removeListener (BuildingEventHandler/jm_getInstance) (:jm_getWaypoint (:jm_getWaypointBehavior this)))
            (:jm_removeListener (BuildingEventHandler/jm_getInstance) this)
            (:jm_addListener (DestroyedEventHandler/jm_getInstance) this)
            (:jm_destroyAndClear (RTSLayerUtil/jm_getInstance) (:jm_getOwnedWaypointList (:jm_getWaypointBehavior this)))))))
    
(set jm_getParentLayer (fn jm_getParentLayer [this]
    (label jreturn
        (return jreturn (this :f_parentLayer)))))
    
(set jm_setParentLayer (fn jm_setParentLayer [this _parentLayer]
        (set (this :f_parentLayer) _parentLayer)))
    
(set jm_getWaypointBehavior (fn jm_getWaypointBehavior [this]
    (label jreturn
        (return jreturn (this :f_waypointBehaviorBase)))))
    
(set jm_setWaypointBehavior (fn jm_setWaypointBehavior [this _unitWaypointHelper]
        (set (this :f_waypointBehaviorBase) _unitWaypointHelper)))
    
(set jm_getWaypointLogHelper (fn jm_getWaypointLogHelper [this]
    (label jreturn
        (return jreturn (this :f_waypointLogHelperP)))))
    
(set jm_getWaypoint2LogHelper (fn jm_getWaypoint2LogHelper [this]
    (label jreturn
        (return jreturn (this :f_waypoint2LogHelperP)))))
    
(set jm_getWaypointRunnableLogHelper (fn jm_getWaypointRunnableLogHelper [this]
    (label jreturn
        (return jreturn (this :f_waypointRunnableLogHelperP)))))
    
(set jm_shouldAddWaypointFromBuilding (fn jm_shouldAddWaypointFromBuilding [this]
    (label jreturn
        (if (not= (this :f_parentLayer) (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
            (do
            (var _parentAdvancedRTSGameLayer (this :f_parentLayer))
            (if (not= (:jm_getType _parentAdvancedRTSGameLayer) 1)
                (do
                (return jreturn true)))))
        (return jreturn false))))
    
(set jm_isWaypointListEmptyOrOnlyTargets (fn jm_isWaypointListEmptyOrOnlyTargets [this]
    (label jreturn
        (if (not= (:jm_getType this) 1)
            (do
            (return jreturn true)))
        (return jreturn false))))
    
(set jm_buildingChase (fn jm_buildingChase [this _allbinaryLayer _cellPosition]
    (label jreturn
        (var _geographicMapCellPosition (:jm_getCurrentGeographicMapCellPosition this))
        (var _buildingDirection (:jm_getDirectionFromCellPositionToAdjacentCellPosition (GeographicMapDirectionUtil/jm_getInstance) _geographicMapCellPosition _cellPosition))
        (var _angleInfo (JR/className (:jm_getRotationAnimationInterface this)))
        (var _angle (:jm_adjustAngleToFrameAngle (FrameUtil/jm_getInstance) (JR/i32 (+ (:jm_getAngle _angleInfo) 90))))
        (var _gameKeyEventFactory (GameKeyEventFactory/jm_getInstance))
        (if (= _buildingDirection ((DirectionFactory/jm_getInstance) :f_UP))
            (do
            (JR/className (this :f_rtsLayer2LogHelper))
            (if (and (> _angle 180) (< _angle 360))
                (do
                (JR/className (this :f_rtsLayer2LogHelper))
                (JR/className (:jm_getGameKeyEventList this))
                (if (<= _angle 190)
                    (do
                    (return jreturn true))))
                (do
                (JR/className (this :f_rtsLayer2LogHelper))
                (JR/className (:jm_getGameKeyEventList this))
                (if (>= _angle 170)
                    (do
                    (return jreturn true))))))
            (if (= _buildingDirection ((DirectionFactory/jm_getInstance) :f_DOWN))
            (do
            (JR/className (this :f_rtsLayer2LogHelper))
            (if (and (> _angle 180) (< _angle 360))
                (do
                (JR/className (this :f_rtsLayer2LogHelper))
                (JR/className (:jm_getGameKeyEventList this))
                (if (> _angle 315)
                    (do
                    (return jreturn true))))
                (do
                (JR/className (this :f_rtsLayer2LogHelper))
                (JR/className (:jm_getGameKeyEventList this))
                (if (< _angle 45)
                    (do
                    (return jreturn true))))))
            (if (= _buildingDirection ((DirectionFactory/jm_getInstance) :f_LEFT))
            (do
            (JR/className (this :f_rtsLayer2LogHelper))
            (if (and (> _angle 90) (< _angle 270))
                (do
                (JR/className (this :f_rtsLayer2LogHelper))
                (JR/className (:jm_getGameKeyEventList this))
                (if (< _angle 135)
                    (do
                    (return jreturn true))))
                (do
                (JR/className (this :f_rtsLayer2LogHelper))
                (JR/className (:jm_getGameKeyEventList this))
                (if (> _angle 45)
                    (do
                    (return jreturn true))))))
            (if (= _buildingDirection ((DirectionFactory/jm_getInstance) :f_RIGHT))
            (do
            (JR/className (this :f_rtsLayer2LogHelper))
            (if (and (> _angle 90) (< _angle 270))
                (do
                (JR/className (this :f_rtsLayer2LogHelper))
                (JR/className (:jm_getGameKeyEventList this))
                (if (> _angle 225)
                    (do
                    (return jreturn true))))
                (do
                (JR/className (this :f_rtsLayer2LogHelper))
                (JR/className (:jm_getGameKeyEventList this))
                (if (and (< _angle 315) (> _angle 180))
                    (do
                    (return jreturn true))))))
            (do
            (return jreturn true))))))
        (return jreturn false))))
    
(set jm_getSurroundingGeographicMapCellPositionList (fn jm_getSurroundingGeographicMapCellPositionList [this]
    (label jreturn
        (var _geographicMapCompositeInterface (this :f_allBinaryGameLayerManagerP))
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (JR/className (this :f_geographicMapCellPositionAreaBase))
        (return jreturn (JR/className (this :f_geographicMapCellPositionAreaBase))))))
    
(set jm_setSelected (fn jm_setSelected [this _selected]
        ((get RTSLayer/jproto :jm_setSelected) this _selected)
        (if (this :f_debug)
            (do
            (if _selected
                (do
                (set (this :f_waypointLogHelperP) (WaypointSelectedLogHelper/jm_getInstance))
                (set (this :f_waypoint2LogHelperP) (Waypoint2SelectedLogHelper/jm_getInstance))
                (set (this :f_waypointRunnableLogHelperP) (WaypointRunnableSelectedLogHelper/jm_getInstance)))
                (do
                (set (this :f_waypointLogHelperP) (WaypointLogHelper/jm_getInstance))
                (set (this :f_waypoint2LogHelperP) (Waypoint2LogHelper/jm_getInstance))
                (set (this :f_waypointRunnableLogHelperP) (WaypointRunnableLogHelper/jm_getInstance))))))))
    
(set jm_onDestroyed (fn jm_onDestroyed [this _destroyedEvent]
        (try
            (do
            (var _layerInterface (:jm_getLayerInterface _destroyedEvent))
            (if (= _layerInterface this)
                (do
                (:jm_removeListener (DestroyedEventHandler/jm_getInstance) this)
                (var _waypoint (:jm_getWaypoint (:jm_getWaypointBehavior this)))
                (:jm_reset _waypoint))))
            ([_e] (do
            (JR/className (this :f_logUtil)))))))

(set jproto (table/setproto @{:jm_updateWaypointBehavior jm_updateWaypointBehavior :jm_initVisibility jm_initVisibility :jm_construct jm_construct :jm_setDestroyed jm_setDestroyed :jm_getParentLayer jm_getParentLayer :jm_setParentLayer jm_setParentLayer :jm_getWaypointBehavior jm_getWaypointBehavior :jm_setWaypointBehavior jm_setWaypointBehavior :jm_getWaypointLogHelper jm_getWaypointLogHelper :jm_getWaypoint2LogHelper jm_getWaypoint2LogHelper :jm_getWaypointRunnableLogHelper jm_getWaypointRunnableLogHelper :jm_shouldAddWaypointFromBuilding jm_shouldAddWaypointFromBuilding :jm_isWaypointListEmptyOrOnlyTargets jm_isWaypointListEmptyOrOnlyTargets :jm_buildingChase jm_buildingChase :jm_getSurroundingGeographicMapCellPositionList jm_getSurroundingGeographicMapCellPositionList :jm_setSelected jm_setSelected :jm_onDestroyed jm_onDestroyed} RTSLayer/jproto))


