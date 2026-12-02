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
# package org.allbinary.game.collision

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./CollidableBaseBehavior :as CollidableBaseBehavior)

# Java class CollidableNeverCollideBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_isCollision nil)
(var jm_collide nil)
(var jm_collideInterface nil)
(var jm_isCollisionInterface nil)

    
(set jnew_1 (fn jnew_1 [_isCollidable]
    (var this (JR/constructorTable @{:jclass "CollidableNeverCollideBehavior" :jname "org.allbinary.game.collision.CollidableNeverCollideBehavior"} jproto))
        (JR/initReceiver this CollidableBaseBehavior/jproto CollidableBaseBehavior/jnew_1 _isCollidable)
    this))
    
(set jm_isCollision (fn jm_isCollision [this _ownerLayer _allbinaryCollidableLayer]
        false))
    
(set jm_collide (fn jm_collide [this _ownerLayer _allbinaryCollidableLayer]
    nil))
    
(set jm_collideInterface (fn jm_collideInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
    nil))
    
(set jm_isCollisionInterface (fn jm_isCollisionInterface [this _ownerLayer _collidableInterfaceCompositeInterface]
        false))

(set jproto (table/setproto @{:java-type "CollidableNeverCollideBehavior" :java-interfaces [] :jm_isCollision jm_isCollision :types_jm_isCollision_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_isCollision_2 jm_isCollision :jm_collide jm_collide :types_jm_collide_2 ["Any" "CollidableCompositeLayer" "CollidableCompositeLayer" ]  :jm_collide_2 jm_collide :jm_collideInterface jm_collideInterface :types_jm_collideInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_collideInterface_2 jm_collideInterface :jm_isCollisionInterface jm_isCollisionInterface :types_jm_isCollisionInterface_2 ["Any" "CollidableCompositeLayer" "CollidableInterfaceCompositeInterface" ]  :jm_isCollisionInterface_2 jm_isCollisionInterface} CollidableBaseBehavior/jproto))


