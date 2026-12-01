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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- CollisionTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/collision/CollisionTypeFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior :as CollidableDestroyableDamageableBehavior)

# Java class CollidableVehicleBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_collide nil)
(var jm_collideInterface nil)
(var jm_collideVehicle nil)
(var jm_collideFriction nil)

    
(set jnew_1 (fn jnew_1 [_collidable]
    (var this (table/setproto @{:jclass "CollidableVehicleBehavior" :f_totalImpactVelocity 0 :f_halfImpactVelocityX 0 :f_halfImpactVelocityY 0} jproto))
    (put this :f_totalImpactVelocity 0)
    
    
        (JR/superInit this (CollidableDestroyableDamageableBehavior/jnew_1 _collidable))
    this))
    
(set jm_collide (fn jm_collide [this _ownerLayer _collidableInterfaceCompositeInterface]
        (var _collisionTypeFactory (CollisionTypeFactory/jm_getInstance))
        (var _collisionType (JR/className (:jm_getCollidableInferface _collidableInterfaceCompositeInterface)))
        (if (= _collisionType (_collisionTypeFactory :f_PICKUP))
            (do
            (var _collidableDestroyableDamageableLayer _ownerLayer)
            (JR/className (:jm_getPickupBehavior _collidableDestroyableDamageableLayer)))
            (if (= _collisionType (_collisionTypeFactory :f_COLLISION))
            (do
            ((get CollidableDestroyableDamageableBehavior/jproto :jm_collide) this _ownerLayer _collidableInterfaceCompositeInterface))
            (do
            (:jm_collideVehicle this _ownerLayer _collidableInterfaceCompositeInterface))))))
    
(set jm_collideInterface (fn jm_collideInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (ForcedLogUtil/jm_log "Don't Use Interface Version It Is Slower" this)))
    
(set jm_collideVehicle (fn jm_collideVehicle [this _ownerLayer _vehiclePropertiesCompositeInterface]
        (var _ownerVehicleLayerInterface _ownerLayer)
        (var _ownerVehicleProperties (:jm_getVehicleProperties _ownerVehicleLayerInterface))
        (var _vehicleProperties (:jm_getVehicleProperties _vehiclePropertiesCompositeInterface))
        (var _impactVelocityX (JR/i32 (- (JR/className (JR/className (:jm_getVelocityProperties _ownerVehicleProperties))) (JR/className (JR/className (:jm_getVelocityProperties _vehicleProperties))))))
        (var _impactVelocityY (JR/i32 (- (JR/className (JR/className (:jm_getVelocityProperties _ownerVehicleProperties))) (JR/className (JR/className (:jm_getVelocityProperties _vehicleProperties))))))
        (if (not= _impactVelocityX 0)
            (do
            (set (this :f_halfImpactVelocityX) (brshift _impactVelocityX 1))
            (JR/className (JR/className (:jm_getVelocityProperties _ownerVehicleProperties)))
            (JR/className (JR/className (:jm_getVelocityProperties _vehicleProperties))))
            (do
            nil))
        (if (not= _impactVelocityY 0)
            (do
            (set (this :f_halfImpactVelocityY) (brshift _impactVelocityY 1))
            (JR/className (JR/className (:jm_getVelocityProperties _ownerVehicleProperties)))
            (JR/className (JR/className (:jm_getVelocityProperties _vehicleProperties))))
            (do
            nil))
        (:jm_collideFriction this _ownerVehicleLayerInterface)
        (:jm_collideFriction this _vehiclePropertiesCompositeInterface)
        (set (this :f_totalImpactVelocity) (+ _impactVelocityX _impactVelocityY))))
    
(set jm_collideFriction (fn jm_collideFriction [this _vehiclePropertiesCompositeInterface]
        (var _vehicleFrictionProperties (JR/className (:jm_getVehicleProperties _vehiclePropertiesCompositeInterface)))
        (JR/className (JR/className (:jm_getVehicleProperties _vehiclePropertiesCompositeInterface)))))

(set jproto (table/setproto @{:jm_collide jm_collide :jm_collideInterface jm_collideInterface :jm_collideVehicle jm_collideVehicle :jm_collideFriction jm_collideFriction} CollidableDestroyableDamageableBehavior/jproto))


