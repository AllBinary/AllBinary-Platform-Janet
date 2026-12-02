# Generated Code Do Not Modify
# package org.allbinary.game.collision

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./CollisionProcessor :as CollisionProcessor)

# Java class Collision2DProcessor
(var jproto nil)
(var jnew_0 nil)
(var jm_isCollision nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Collision2DProcessor" :jname "org.allbinary.game.collision.Collision2DProcessor"} jproto))
    (JR/initReceiver this CollisionProcessor/jproto CollisionProcessor/jnew_0)
    this))

    
(set jm_isCollision (fn jm_isCollision [this _myLayer _myLayer2]
        (if (or (or (or (>= (JR/invoke _myLayer2 :jm_getXP) (JR/invoke _myLayer :jm_getX2)) (>= (JR/invoke _myLayer2 :jm_getYP) (JR/invoke _myLayer :jm_getY2))) (<= (JR/invoke _myLayer2 :jm_getX2) (JR/invoke _myLayer :jm_getXP))) (<= (JR/invoke _myLayer2 :jm_getY2) (JR/invoke _myLayer :jm_getYP)))
            (do
            (break false))
            (do
            (break true)))))

(set jproto (table/setproto @{:java-type "Collision2DProcessor" :java-interfaces [] :jm_isCollision jm_isCollision :types_jm_isCollision_2 ["Any" "AllBinaryLayer" "AllBinaryLayer" ]  :jm_isCollision_2 jm_isCollision} CollisionProcessor/jproto))


