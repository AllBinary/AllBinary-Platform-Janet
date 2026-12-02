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
# package org.allbinary.game.collision.layer

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class AllBinaryCollisionManager
(var jproto nil)
(var jcell_allBinaryCollisionManager :jnone)
(var jstatic_allBinaryCollisionManager nil)
(var jsetstatic_allBinaryCollisionManager nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_process nil)
(var jm_collide nil)

(set jstatic_allBinaryCollisionManager (fn jstatic_allBinaryCollisionManager []
  (when (= jcell_allBinaryCollisionManager :jnone) (set jcell_allBinaryCollisionManager (jnew_0)))
  jcell_allBinaryCollisionManager))
(set jsetstatic_allBinaryCollisionManager (fn jsetstatic_allBinaryCollisionManager [value] (set jcell_allBinaryCollisionManager value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinaryCollisionManager" :jname "org.allbinary.game.collision.layer.AllBinaryCollisionManager"} jproto))
    this))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_allBinaryCollisionManager)))
    
(set jm_process (fn jm_process [this _layerManager _collidableInterfaceCompositeInterface _startIndex]
        (var _size (JR/invoke _layerManager :jm_getSize))
        (do
            (var _index (JR/i32 (+ _startIndex 1)))
            (while (< _index _size)
                (do
            (var _collidableInterfaceCompositeInterface2 (JR/invoke _layerManager :jm_getLayerAt _index))
            (JR/invoke this :jm_collide _layerManager _collidableInterfaceCompositeInterface _collidableInterfaceCompositeInterface2))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_collide (fn jm_collide [this _layerManager _collidableInterfaceCompositeInterface _collidableInterfaceCompositeInterface2]
        (var _collidableBase2 (JR/invoke _collidableInterfaceCompositeInterface2 :jm_getCollidableInferface))
        (var _collidableBase (JR/invoke _collidableInterfaceCompositeInterface :jm_getCollidableInferface))
        (if (JR/invoke _collidableBase2 :jm_isCollidable _collidableInterfaceCompositeInterface)
            (do
            (if (JR/invoke _collidableBase :jm_isCollisionInterface _collidableInterfaceCompositeInterface _collidableInterfaceCompositeInterface2)
                (do
                (JR/invoke _collidableBase :jm_collideInterface _collidableInterfaceCompositeInterface _collidableInterfaceCompositeInterface2)
                (JR/invoke _collidableBase2 :jm_collideInterface _collidableInterfaceCompositeInterface _collidableInterfaceCompositeInterface)))))))

(set jproto @{:java-type "AllBinaryCollisionManager" :java-interfaces [] :jm_process jm_process :types_jm_process_3 ["Any" "LayerManager" "CollidableInterfaceCompositeInterface" "INT" ]  :jm_process_3 jm_process :jm_collide jm_collide :types_jm_collide_3 ["Any" "LayerManager" "CollidableInterfaceCompositeInterface" "CollidableInterfaceCompositeInterface" ]  :jm_collide_3 jm_collide})


