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
# package org.allbinary.game.layer.weapon

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CollidableHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/collision/CollidableHelperFactory" "jm_getInstance" args))
(defn- CollisionTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/collision/CollisionTypeFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior :as CollidableDestroyableDamageableBehavior)
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))

# Java class CollidableWeaponBehavior
(var jproto nil)
(var jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR :jnone)
(var jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR nil)
(var jsetstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR nil)
(var jnew_1 nil)
(var jm_getNullInstance nil)
(var jm_init nil)
(var jm_isCollision nil)
(var jm_collide nil)
(var jm_isCollisionInterface nil)
(var jm_collideInterface nil)
(var jm_getCollisionTypeWith nil)
(var jm_isCollided nil)
(var jm_setCollided nil)

(set jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR (fn jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR []
  (when (= jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR :jnone) (set jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR))
(set jsetstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR (fn jsetstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR [value] (set jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR value)))

    
(set jm_getNullInstance (fn jm_getNullInstance []
        (if (= (jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR (jnew_1 false))))
        (jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR)))
    
(set jnew_1 (fn jnew_1 [_collidable]
    (var this (JR/constructorTable @{:jclass "CollidableWeaponBehavior" :jname "org.allbinary.game.layer.weapon.CollidableWeaponBehavior" :f_collided false :f_collisionHelper nil} jproto))
        (JR/initReceiver this CollidableDestroyableDamageableBehavior/jproto CollidableDestroyableDamageableBehavior/jnew_1 _collidable)
    
    
        (JR/invoke this :jm_setCollided false)
        (JR/invoke this :jm_setCollidable true)
        (set (this :f_collisionHelper) (CollidableHelperFactory/jm_getInstance))
    this))
    
(set jm_init (fn jm_init [this _sourceLayerInterface]
        (JR/invoke this :jm_setCollided false)
        (JR/invoke (this :f_collisionHelper) :jm_setOwnerLayerInterface _sourceLayerInterface)))
    
(set jm_isCollision (fn jm_isCollision [this _ownerLayer _collisionLayer]
        (if (JR/invoke (this :f_collisionHelper) :jm_isCollidable _collisionLayer)
            (do
            (if (not= ((JR/invoke _ownerLayer :jm_getGroupInterface) 0) ((JR/invoke _collisionLayer :jm_getGroupInterface) 0))
                (do
                (break (JR/invokeFrom CollidableDestroyableDamageableBehavior/jproto this :jm_isCollision _ownerLayer _collisionLayer))))))
        (break false)))
    
(set jm_collide (fn jm_collide [this _ownerLayer _collisionLayer]
        (JR/invokeFrom CollidableDestroyableDamageableBehavior/jproto this :jm_collide _ownerLayer _collisionLayer)
        (set (this :f_collided) true)))
    
(set jm_isCollisionInterface (fn jm_isCollisionInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (if (JR/invoke (this :f_collisionHelper) :jm_isCollidable _collidableInterfaceCompositeInterface)
            (do
            (var _layerInterface _collidableInterfaceCompositeInterface)
            (if (not= ((JR/invoke _ownerLayer :jm_getGroupInterface) 0) ((JR/invoke _layerInterface :jm_getGroupInterface) 0))
                (do
                (if (JR/invoke (this :f_layerCollisionUtil) :jm_isCollision _ownerLayer _layerInterface)
                    (do
                    (break true)))))))
        (break false)))
    
(set jm_collideInterface (fn jm_collideInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        (var _ownerDamageableInterface _ownerLayer)
        (var _damageableInterface _collidableInterfaceCompositeInterface)
        (JR/invoke (this :f_damageUtil) :jm_process _ownerDamageableInterface _damageableInterface)
        (set (this :f_collided) true)))
    
(set jm_getCollisionTypeWith (fn jm_getCollisionTypeWith [this _layerInterface]
        ((CollisionTypeFactory/jm_getInstance) :f_COLLISION)))
    
(set jm_isCollided (fn jm_isCollided [this]
        (this :f_collided)))
    
(set jm_setCollided (fn jm_setCollided [this _collided]
        (set (this :f_collided) _collided)))

(set jproto (table/setproto @{:java-type "CollidableWeaponBehavior" :java-interfaces [] :jm_init jm_init :types_jm_init_1 ["Any" "AllBinaryLayer" ]  :jm_init_1 jm_init :jm_isCollision jm_isCollision :types_jm_isCollision_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_isCollision_2 jm_isCollision :jm_collide jm_collide :types_jm_collide_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_collide_2 jm_collide :jm_isCollisionInterface jm_isCollisionInterface :types_jm_isCollisionInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_isCollisionInterface_2 jm_isCollisionInterface :jm_collideInterface jm_collideInterface :types_jm_collideInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_collideInterface_2 jm_collideInterface :jm_getCollisionTypeWith jm_getCollisionTypeWith :types_jm_getCollisionTypeWith_1 ["Any" "AllBinaryLayer" ]  :jm_getCollisionTypeWith_1 jm_getCollisionTypeWith :jm_isCollided jm_isCollided :jm_isCollided_0 jm_isCollided :jm_setCollided jm_setCollided :jm_setCollided_1 jm_setCollided} CollidableDestroyableDamageableBehavior/jproto))


