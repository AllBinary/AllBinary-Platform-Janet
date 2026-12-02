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
(defn- CollidableAlwaysPickupNeverCollideBehaviorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/collision/CollidableAlwaysPickupNeverCollideBehaviorFactory" "jm_getInstance" args))
(defn- DestroyedLayerProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/destroy/DestroyedLayerProcessor" "jm_getInstance" args))
(defn- BasicGroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/identification/BasicGroupFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer :as MultiPlayerGameLayer)
(defn- CountedPickedUpLayerInterfaceFactory/jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY [& args] (JR/call jfile "./CountedPickedUpLayerInterfaceFactory" "jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY" args))

# Java class PickupLayer
(var jproto nil)
(var jnew_7 nil)
(var jm_init nil)
(var jm_initXYZ nil)
(var jm_paint nil)
(var jm_paintThreed nil)
(var jm_getPickedUpLayerInterfaceFactoryInterface nil)
(var jm_setPickedUp nil)
(var jm_isDestroyed nil)
(var jm_setDestroyed nil)
(var jm_damage nil)
(var jm_getDamage nil)
(var jm_set nil)

    
(set jnew_7 (fn jnew_7 [_name _remoteInfo _total _pickedUpLayerInterfaceFactoryInterface _animationInterface _rectangle _viewPosition]
    (var this (JR/constructorTable @{:jclass "PickupLayer" :jname "org.allbinary.game.layer.pickup.PickupLayer" :f_pickedUpLayerInterfaceFactoryInterface nil :f_destroyed false :f_animationInterface nil} jproto))
        (JR/initReceiver this MultiPlayerGameLayer/jproto MultiPlayerGameLayer/jnew_5 _remoteInfo ((BasicGroupFactory/jm_getInstance) :f_NONE_ARRAY) _name _rectangle _viewPosition)
    (put this :f_pickedUpLayerInterfaceFactoryInterface (CountedPickedUpLayerInterfaceFactory/jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY))
    
    (put this :f_animationInterface (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0))
        (JR/invoke this :jm_setCollidableInferface (JR/invoke (CollidableAlwaysPickupNeverCollideBehaviorFactory/jm_getInstance) :jm_createBehavior))
        (JR/invoke this :jm_setLayerWidth 10)
        (JR/invoke this :jm_setLayerHeight 10)
        (JR/invoke this :jm_init _pickedUpLayerInterfaceFactoryInterface _animationInterface)
    this))
    
(set jm_init (fn jm_init [this _pickedUpLayerInterfaceFactoryInterface _animationInterface]
        (set (this :f_pickedUpLayerInterfaceFactoryInterface) _pickedUpLayerInterfaceFactoryInterface)
        (set (this :f_animationInterface) _animationInterface)
        (JR/invoke this :jm_setDestroyed false)))
    
(set jm_initXYZ (fn jm_initXYZ [this _x _y _z]
        (JR/invoke this :jm_setPosition _x _y _z)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (var _viewPosition (JR/invoke this :jm_getViewPosition))
        (var _viewX (JR/invoke _viewPosition :jm_getX))
        (var _viewY (JR/invoke _viewPosition :jm_getY))
        (JR/invoke (this :f_animationInterface) :jm_paintXY _graphics _viewX _viewY)))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
        (var _viewPosition (JR/invoke this :jm_getViewPosition))
        (var _viewX (JR/invoke _viewPosition :jm_getX))
        (var _viewY (JR/invoke _viewPosition :jm_getY))
        (JR/invoke (this :f_animationInterface) :jm_paintThreedXYZ _graphics _viewX _viewY 3)))
    
(set jm_getPickedUpLayerInterfaceFactoryInterface (fn jm_getPickedUpLayerInterfaceFactoryInterface [this]
        (this :f_pickedUpLayerInterfaceFactoryInterface)))
    
(set jm_setPickedUp (fn jm_setPickedUp [this]
        (JR/invoke this :jm_setDestroyed true)))
    
(set jm_isDestroyed (fn jm_isDestroyed [this]
        (this :f_destroyed)))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        (set (this :f_destroyed) _destroyed)
        (if (JR/invoke this :jm_isDestroyed)
            (do
            (JR/invoke (DestroyedLayerProcessor/jm_getInstance) :jm_add this)))))
    
(set jm_damage (fn jm_damage [this _damage _damageType]
    nil))
    
(set jm_getDamage (fn jm_getDamage [this _damageType]
        0))
    
(set jm_set (fn jm_set [this _gl]
        (var _openGLSurfaceChangedInterface (this :f_animationInterface))
        (JR/invoke _openGLSurfaceChangedInterface :jm_set _gl)))

(set jproto (table/setproto @{:java-type "PickupLayer" :java-interfaces ["PickedUpLayerInterface" "PickupableInterface" ] :jm_init jm_init :types_jm_init_2 ["Any" "PickedUpLayerInterfaceFactoryInterface" "Animation" ]  :jm_init_2 jm_init :jm_initXYZ jm_initXYZ :jm_initXYZ_3 jm_initXYZ :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed :jm_getPickedUpLayerInterfaceFactoryInterface jm_getPickedUpLayerInterfaceFactoryInterface :jm_getPickedUpLayerInterfaceFactoryInterface_0 jm_getPickedUpLayerInterfaceFactoryInterface :jm_setPickedUp jm_setPickedUp :jm_setPickedUp_0 jm_setPickedUp :jm_isDestroyed jm_isDestroyed :jm_isDestroyed_0 jm_isDestroyed :jm_setDestroyed jm_setDestroyed :jm_setDestroyed_1 jm_setDestroyed :jm_damage jm_damage :jm_damage_2 jm_damage :jm_getDamage jm_getDamage :jm_getDamage_1 jm_getDamage :jm_set jm_set :types_jm_set_1 ["Any" "GL" ]  :jm_set_1 jm_set} MultiPlayerGameLayer/jproto))


