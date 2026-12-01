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
# package org.allbinary.game.layer.pickup

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- RemoteInfo/jstatic_REMOTE_INFO [& args] (JR/call jfile "../../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" "jstatic_REMOTE_INFO" args))
(defn- TileLayerPositionIntoViewPosition/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/view/TileLayerPositionIntoViewPosition" "jnew_0" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- ViewPositionEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/view/event/ViewPositionEventHandler" "jm_getInstance" args))
(import ./PickupLayer :as PickupLayer)
(defn- CountedPickedUpLayerInterfaceFactory/jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY [& args] (JR/call jfile "./CountedPickedUpLayerInterfaceFactory" "jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY" args))

# Java class RaceTrackPickupLayer
(var jproto nil)
(var jcell_NAME :jnone)
(var jstatic_NAME nil)
(var jsetstatic_NAME nil)
(var jnew_0 nil)
(var jm_setTiledLayer nil)
(var jm_setDestroyed nil)

(set jstatic_NAME (fn jstatic_NAME []
  (when (= jcell_NAME :jnone) (set jcell_NAME "RaceTrackPickupLayer"))
  jcell_NAME))
(set jsetstatic_NAME (fn jsetstatic_NAME [value] (set jcell_NAME value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackPickupLayer" :f_viewPositionEventHandler nil} jproto))
    (put this :f_viewPositionEventHandler (ViewPositionEventHandler/jm_getInstance))
        (JR/superInit this (PickupLayer/jnew_7 (jstatic_NAME) (RemoteInfo/jstatic_REMOTE_INFO) 0 (CountedPickedUpLayerInterfaceFactory/jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY) (JR/className (NullAnimationFactory/jm_getFactoryInstance)) (Rectangle/jnew_3 ((PointFactory/jm_getInstance) :f_ZERO_ZERO) 0 0) (TileLayerPositionIntoViewPosition/jnew_0)))
    this))
    
(set jm_setTiledLayer (fn jm_setTiledLayer [this _tiledLayer]
        (var _viewPosition (:jm_getViewPosition this))
        (:jm_setTiledLayer _viewPosition _tiledLayer)
        (:jm_addListener (this :f_viewPositionEventHandler) this)))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        ((get PickupLayer/jproto :jm_setDestroyed) this _destroyed)
        (if (:jm_isDestroyed this)
            (do
            (:jm_removeListener (this :f_viewPositionEventHandler) this)))))

(set jproto (table/setproto @{:jm_setTiledLayer jm_setTiledLayer :jm_setDestroyed jm_setDestroyed} PickupLayer/jproto))


