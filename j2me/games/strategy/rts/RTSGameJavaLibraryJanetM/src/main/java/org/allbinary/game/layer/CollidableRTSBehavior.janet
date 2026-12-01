# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
(defn- CollisionTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/collision/CollisionTypeFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior :as CollidableDestroyableDamageableBehavior)

# Java class CollidableRTSBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_isCollision nil)
(var jm_collide nil)
(var jm_collideNone nil)

    
(set jnew_1 (fn jnew_1 [_collidable]
    (var this (table/setproto @{:jclass "CollidableRTSBehavior"} jproto))
        (JR/superInit this (CollidableDestroyableDamageableBehavior/jnew_1 _collidable))
    this))
    
(set jm_isCollision (fn jm_isCollision [this _ownerLayer _collidableInterfaceCompositeInterface]
    (label jreturn
        (var _collisionTypeFactory (CollisionTypeFactory/jm_getInstance))
        (var _collisionType (JR/className (:jm_getCollidableInferface _collidableInterfaceCompositeInterface)))
        (if (= _collisionType (_collisionTypeFactory :f_PICKUP))
            (do
            nil)
            (if (= _collisionType (_collisionTypeFactory :f_COLLISION))
            (do
            (return jreturn ((get CollidableDestroyableDamageableBehavior/jproto :jm_isCollision) this _ownerLayer _collidableInterfaceCompositeInterface)))
            (do
            (if (or (or (or (<= (:jm_getX2 _collidableInterfaceCompositeInterface) (:jm_getXP _ownerLayer)) (<= (:jm_getY2 _collidableInterfaceCompositeInterface) (:jm_getYP _ownerLayer))) (>= (:jm_getYP _collidableInterfaceCompositeInterface) (:jm_getY2 _ownerLayer))) (>= (:jm_getXP _collidableInterfaceCompositeInterface) (:jm_getX2 _ownerLayer)))
                (do
                (return jreturn false))
                (do
                (return jreturn true))))))
        (return jreturn false))))
    
(set jm_collide (fn jm_collide [this _ownerLayer _collidableInterfaceCompositeInterface]
        (var _collisionTypeFactory (CollisionTypeFactory/jm_getInstance))
        (var _collisionType (JR/className (:jm_getCollidableInferface _collidableInterfaceCompositeInterface)))
        (if (= _collisionType (_collisionTypeFactory :f_PICKUP))
            (do
            nil)
            (if (= _collisionType (_collisionTypeFactory :f_COLLISION))
            (do
            ((get CollidableDestroyableDamageableBehavior/jproto :jm_collide) this _ownerLayer _collidableInterfaceCompositeInterface))
            (do
            (:jm_collideNone this _ownerLayer _collidableInterfaceCompositeInterface))))))
    
(set jm_collideNone (fn jm_collideNone [this _ownerLayer _collidableInterface]
    nil))

(set jproto (table/setproto @{:jm_isCollision jm_isCollision :jm_collide jm_collide :jm_collideNone jm_collideNone} CollidableDestroyableDamageableBehavior/jproto))


