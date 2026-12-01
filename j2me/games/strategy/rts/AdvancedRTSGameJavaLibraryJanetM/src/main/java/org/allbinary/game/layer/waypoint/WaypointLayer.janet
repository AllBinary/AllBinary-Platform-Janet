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
# package org.allbinary.game.layer.waypoint

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Health/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/health/Health" "jnew_1" args))
(defn- NullRTSFormInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/form/NullRTSFormInputFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/layer/AdvancedRTSGameLayer :as AdvancedRTSGameLayer)
(defn- AdvancedRTSProperties/jm_createProperties [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/AdvancedRTSProperties" "jm_createProperties" args))
(defn- TileLayerPositionIntoViewPosition/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" "jnew_0" args))
(defn- AttackSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/AttackSound" "jm_getInstance" args))
(defn- CollidableWaypointBehavior/jnew_1 [& args] (JR/call jfile "./CollidableWaypointBehavior" "jnew_1" args))
(defn- Waypoint/jnew_2 [& args] (JR/call jfile "./Waypoint" "jnew_2" args))
(defn- WaypointCellPositionHistory/jm_getInstance [& args] (JR/call jfile "./WaypointCellPositionHistory" "jm_getInstance" args))

# Java class WaypointLayer
(var jproto nil)
(var jnew_10 nil)
(var jm_construct nil)
(var jm_paint nil)
(var jm_processTick nil)
(var jm_damage nil)
(var jm_getDamage nil)
(var jm_setDestroyed nil)
(var jm_getType nil)
(var jm_getStaticType nil)
(var jm_isSelfUpgradeable nil)

    
(set jnew_10 (fn jnew_10 [_remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y]
    (var this (table/setproto @{:jclass "WaypointLayer"} jproto))
        (JR/superInit this (AdvancedRTSGameLayer/jnew_18 _remoteInfo _parentLayer (AdvancedRTSProperties/jm_createProperties) _groupInterface _rootName _name (Health/jnew_1 1000) (NullRTSFormInputFactory/jm_getInstance) _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y (TileLayerPositionIntoViewPosition/jnew_0)))
        (:jm_setCollidableInferface this (CollidableWaypointBehavior/jnew_1 true))
        (JR/className (:jm_getWaypointBehavior this))
        (:jm_setAnimationInterface this (this :f_indexedButShouldBeRotationAnimationInterface))
    this))
    
(set jm_construct (fn jm_construct [this _rtsPlayerLayerInterface]
        (set (this :f_percentCompleteP) 100)
        (:jm_initVisibility this _rtsPlayerLayerInterface)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (if (:jm_isVisible this)
            (do
            ((get AdvancedRTSGameLayer/jproto :jm_paint) this _graphics)))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
        (try
            (do
            (JR/className (this :f_indexedButShouldBeRotationAnimationInterface)))
            ([_e] (do
            (JR/className (this :f_logUtil)))))))
    
(set jm_damage (fn jm_damage [this _damage _damageType]
    nil))
    
(set jm_getDamage (fn jm_getDamage [this _damageType]
    (label jreturn
        (return jreturn 0))))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        ((get AdvancedRTSGameLayer/jproto :jm_setDestroyed) this _destroyed)
        (if (:jm_isDestroyed this)
            (do
            (:jm_removeLayer (WaypointCellPositionHistory/jm_getInstance) this)))))
    
(set jm_getType (fn jm_getType [this]
    (label jreturn
        (return jreturn (jm_getStaticType)))))
    
(set jm_getStaticType (fn jm_getStaticType []
    (label jreturn
        (return jreturn 4))))
    
(set jm_isSelfUpgradeable (fn jm_isSelfUpgradeable [this]
    (label jreturn
        (return jreturn false))))

(set jproto (table/setproto @{:jm_construct jm_construct :jm_paint jm_paint :jm_processTick jm_processTick :jm_damage jm_damage :jm_getDamage jm_getDamage :jm_setDestroyed jm_setDestroyed :jm_getType jm_getType :jm_isSelfUpgradeable jm_isSelfUpgradeable} AdvancedRTSGameLayer/jproto))


