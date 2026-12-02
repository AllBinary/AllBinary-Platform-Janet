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
(import ../../../../org/allbinary/layer/LayerProcessor :as LayerProcessor)
(defn- OptimizedAllBinaryCollisionLayerManager/jnew_0 [& args] (JR/call jfile "./OptimizedAllBinaryCollisionLayerManager" "jnew_0" args))

# Java class OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
(var jproto nil)
(var jnew_0 nil)
(var jm_processAt nil)
(var jm_isProcessorLayer nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" :jname "org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer"} jproto))
        (JR/initReceiver this LayerProcessor/jproto LayerProcessor/jnew_1 (OptimizedAllBinaryCollisionLayerManager/jnew_0))
    this))
    
(set jm_processAt (fn jm_processAt [this _allBinaryLayerManager _layerInterface _startIndex]
        (var _collidableInterfaceCompositeInterface _layerInterface)
        (var _collidableBase (JR/invoke _collidableInterfaceCompositeInterface :jm_getCollidableInferface))
        (if (JR/invoke _collidableBase :jm_isCollidable _collidableInterfaceCompositeInterface)
            (do
            (var _layerManager (JR/invoke this :jm_getLayerManager))
            (var _size (JR/invoke _layerManager :jm_getSize))
            (var _collidableInterfaceCompositeInterface2 nil)
            (var _collidableBase2 nil)
            (do
                (var _index (JR/i32 (+ _startIndex 1)))
                (while (< _index _size)
                    (do
                (set _collidableInterfaceCompositeInterface2 (JR/invoke _layerManager :jm_getLayerAt _index))
                (set _collidableBase2 (JR/invoke _collidableInterfaceCompositeInterface2 :jm_getCollidableInferface))
                (if (and (JR/invoke _collidableBase2 :jm_isCollidable _collidableInterfaceCompositeInterface) (JR/invoke _collidableBase :jm_isCollision _collidableInterfaceCompositeInterface _collidableInterfaceCompositeInterface2))
                    (do
                    (JR/invoke _collidableBase :jm_collide _collidableInterfaceCompositeInterface _collidableInterfaceCompositeInterface2)
                    (JR/invoke _collidableBase2 :jm_collide _collidableInterfaceCompositeInterface2 _collidableInterfaceCompositeInterface))))
                    (do (set _index (JR/i32 (+ _index 1))))))))))
    
(set jm_isProcessorLayer (fn jm_isProcessorLayer [this _layerInterface]
        (if (JR/invoke _layerInterface :jm_implmentsCollidableInterface)
            (do
            (break true))
            (do
            (break false)))))

(set jproto (table/setproto @{:java-type "OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" :java-interfaces [] :jm_processAt jm_processAt :types_jm_processAt_3 ["Any" "AllBinaryLayerManager" "AllBinaryLayer" "INT" ]  :jm_processAt_3 jm_processAt :jm_isProcessorLayer jm_isProcessorLayer :types_jm_isProcessorLayer_1 ["Any" "AllBinaryLayer" ]  :jm_isProcessorLayer_1 jm_isProcessorLayer} LayerProcessor/jproto))


