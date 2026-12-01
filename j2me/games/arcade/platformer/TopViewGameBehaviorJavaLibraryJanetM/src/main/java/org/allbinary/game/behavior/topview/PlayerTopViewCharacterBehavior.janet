# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
(defn- TrackingEventCircularStaticPool/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEventCircularStaticPool" "jm_getInstance" args))
(defn- TrackingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEventHandler" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicGeographicMapUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" "jm_getInstance" args))
(import ./TopViewCharacterBehavior :as TopViewCharacterBehavior)

# Java class PlayerTopViewCharacterBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_terrainEvent nil)
(var jm_terrainMove nil)
(var jm_moveIfOnScreen nil)
(var jm_isTiledLayerMoveable nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PlayerTopViewCharacterBehavior" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (JR/superInit this (TopViewCharacterBehavior/jnew_0))
    this))

    
(set jm_terrainEvent (fn jm_terrainEvent [this _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellPosition]
        (:jm_fireEvent (TrackingEventHandler/jm_getInstance) (:jm_getNextInstance (TrackingEventCircularStaticPool/jm_getInstance) _layer))))
    
(set jm_terrainMove (fn jm_terrainMove [this _layer _geographicMapInterfaceArray _x _y]
        (var _basicGeographicMapUtil (BasicGeographicMapUtil/jm_getInstance))
        (:jm_setPosition _basicGeographicMapUtil _geographicMapInterfaceArray _x _y)))
    
(set jm_moveIfOnScreen (fn jm_moveIfOnScreen [this _layer _ax _ay]
    nil))
    
(set jm_isTiledLayerMoveable (fn jm_isTiledLayerMoveable [this _terrainTiledLayer _x _y]
    (label jreturn
        (return jreturn (and (or (< (JR/i32 (+ (:jm_getXP _terrainTiledLayer) (:jm_getLastWidth (DisplayInfoSingleton/jm_getInstance)))) (:jm_getWidth _terrainTiledLayer)) (< _x 0)) (or (> (:jm_getXP _terrainTiledLayer) 0) (> _x 0)))))))

(set jproto (table/setproto @{:jm_terrainEvent jm_terrainEvent :jm_terrainMove jm_terrainMove :jm_moveIfOnScreen jm_moveIfOnScreen :jm_isTiledLayerMoveable jm_isTiledLayerMoveable} TopViewCharacterBehavior/jproto))


