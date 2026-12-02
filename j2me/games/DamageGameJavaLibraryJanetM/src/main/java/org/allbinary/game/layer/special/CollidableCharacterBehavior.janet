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
# package org.allbinary.game.layer.special

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CollisionTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/collision/CollisionTypeFactory" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(import ./CollidableDestroyableDamageableBehavior :as CollidableDestroyableDamageableBehavior)

# Java class CollidableCharacterBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_collide nil)
(var jm_collideInterface nil)

    
(set jnew_1 (fn jnew_1 [_collidable]
    (var this (JR/constructorTable @{:jclass "CollidableCharacterBehavior" :jname "org.allbinary.game.layer.special.CollidableCharacterBehavior"} jproto))
        (JR/initReceiver this CollidableDestroyableDamageableBehavior/jproto CollidableDestroyableDamageableBehavior/jnew_1 _collidable)
    this))
    
(set jm_collide (fn jm_collide [this _ownerLayer _collidableInterfaceCompositeInterface]
        (var _collisionTypeFactory (CollisionTypeFactory/jm_getInstance))
        (var _collisionType (JR/invoke (JR/invoke _collidableInterfaceCompositeInterface :jm_getCollidableInferface) :jm_getCollisionTypeWith _ownerLayer))
        (if (= _collisionType (_collisionTypeFactory :f_PICKUP))
            (do
            (var _collidableDestroyableDamageableLayer _ownerLayer)
            (JR/invoke (JR/invoke _collidableDestroyableDamageableLayer :jm_getPickupBehavior) :jm_doPickupLayer _collidableInterfaceCompositeInterface))
            (do
            (JR/invokeFrom CollidableDestroyableDamageableBehavior/jproto this :jm_collide _ownerLayer _collidableInterfaceCompositeInterface)))))
    
(set jm_collideInterface (fn jm_collideInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (ForcedLogUtil/jm_log ((this :f_commonStrings) :f_NOT_IMPLEMENTED) this)))

(set jproto (table/setproto @{:java-type "CollidableCharacterBehavior" :java-interfaces [] :jm_collide jm_collide :types_jm_collide_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_collide_2 jm_collide :jm_collideInterface jm_collideInterface :types_jm_collideInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_collideInterface_2 jm_collideInterface} CollidableDestroyableDamageableBehavior/jproto))


