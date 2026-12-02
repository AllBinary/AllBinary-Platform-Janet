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
(import ../../../../../org/allbinary/game/collision/CollidableBaseBehavior :as CollidableBaseBehavior)
(defn- DamageUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/damage/DamageUtil" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))

# Java class CollidableDestroyableDamageableBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_isCollision nil)
(var jm_collide nil)
(var jm_isCollisionInterface nil)
(var jm_collideInterface nil)

    
(set jnew_1 (fn jnew_1 [_collidable]
    (var this (JR/constructorTable @{:jclass "CollidableDestroyableDamageableBehavior" :jname "org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior" :f_damageUtil nil} jproto))
        (JR/initReceiver this CollidableBaseBehavior/jproto CollidableBaseBehavior/jnew_1 _collidable)
    (put this :f_damageUtil (DamageUtil/jm_getInstance))
    this))
    
(set jm_isCollision (fn jm_isCollision [this _ownerLayer _collisionLayer]
        (if (not= ((JR/invoke _ownerLayer :jm_getGroupInterface) 0) ((JR/invoke _collisionLayer :jm_getGroupInterface) 0))
            (do
            (break (JR/invokeFrom CollidableBaseBehavior/jproto this :jm_isCollision _ownerLayer _collisionLayer))))
        (break false)))
    
(set jm_collide (fn jm_collide [this _ownerLayer _collidableInterfaceCompositeInterface]
        (var _ownerCollidableDestroyableDamageableLayer _ownerLayer)
        (var _collidableDestroyableDamageableLayer _collidableInterfaceCompositeInterface)
        (JR/invoke _ownerCollidableDestroyableDamageableLayer :jm_damage (JR/invoke _collidableDestroyableDamageableLayer :jm_getDamage 0) 0)))
    
(set jm_isCollisionInterface (fn jm_isCollisionInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (ForcedLogUtil/jm_log "No Longer Used" this)
        false))
    
(set jm_collideInterface (fn jm_collideInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (ForcedLogUtil/jm_log "No Longer Used" this)))

(set jproto (table/setproto @{:java-type "CollidableDestroyableDamageableBehavior" :java-interfaces [] :jm_isCollision jm_isCollision :types_jm_isCollision_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_isCollision_2 jm_isCollision :jm_collide jm_collide :types_jm_collide_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_collide_2 jm_collide :jm_isCollisionInterface jm_isCollisionInterface :types_jm_isCollisionInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_isCollisionInterface_2 jm_isCollisionInterface :jm_collideInterface jm_collideInterface :types_jm_collideInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_collideInterface_2 jm_collideInterface} CollidableBaseBehavior/jproto))


