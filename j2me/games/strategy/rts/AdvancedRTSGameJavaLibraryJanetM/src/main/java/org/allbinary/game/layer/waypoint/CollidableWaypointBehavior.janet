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
(import ../../../../../org/allbinary/game/layer/CollidableRTSBehavior :as CollidableRTSBehavior)

# Java class CollidableWaypointBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_isCollision nil)
(var jm_collide nil)
(var jm_isCollisionInterface nil)
(var jm_collideInterface nil)

    
(set jnew_1 (fn jnew_1 [_collidable]
    (var this (table/setproto @{:jclass "CollidableWaypointBehavior"} jproto))
        (JR/superInit this (CollidableRTSBehavior/jnew_1 _collidable))
    this))
    
(set jm_isCollision (fn jm_isCollision [this _ownerLayer _collisionLayer]
    (label jreturn
        (return jreturn false))))
    
(set jm_collide (fn jm_collide [this _ownerLayer _collisionLayer]
    nil))
    
(set jm_isCollisionInterface (fn jm_isCollisionInterface [this _ownerLayer _collidableInterface]
    (label jreturn
        (return jreturn false))))
    
(set jm_collideInterface (fn jm_collideInterface [this _ownerLayer _collidableInterface]
    nil))

(set jproto (table/setproto @{:jm_isCollision jm_isCollision :jm_collide jm_collide :jm_isCollisionInterface jm_isCollisionInterface :jm_collideInterface jm_collideInterface} CollidableRTSBehavior/jproto))


