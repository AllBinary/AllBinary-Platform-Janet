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
(import ../../../../../org/allbinary/layer/LayerProcessor :as LayerProcessor)
(defn- CollidableInterfaceLayerManager/jnew_0 [& args] (JR/call jfile "./CollidableInterfaceLayerManager" "jnew_0" args))
(defn- AllBinaryCollisionManager/jm_getInstance [& args] (JR/call jfile "./AllBinaryCollisionManager" "jm_getInstance" args))

# Java class CollidableInterfaceLayerProcessor
(var jproto nil)
(var jnew_0 nil)
(var jm_processAt nil)
(var jm_isProcessorLayer nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CollidableInterfaceLayerProcessor" :jname "org.allbinary.game.collision.layer.CollidableInterfaceLayerProcessor"} jproto))
        (JR/initReceiver this LayerProcessor/jproto LayerProcessor/jnew_1 (CollidableInterfaceLayerManager/jnew_0))
    this))
    
(set jm_processAt (fn jm_processAt [this _allBinaryLayerManager _layerInterface _index]
        (var _collidableInterfaceCompositeInterface _layerInterface)
        (if (JR/invoke (JR/invoke _collidableInterfaceCompositeInterface :jm_getCollidableInferface) :jm_isCollidable _collidableInterfaceCompositeInterface)
            (do
            (JR/invoke (AllBinaryCollisionManager/jm_getInstance) :jm_process (JR/invoke this :jm_getLayerManager) _collidableInterfaceCompositeInterface _index)))))
    
(set jm_isProcessorLayer (fn jm_isProcessorLayer [this _layerInterface]
        (if (JR/invoke _layerInterface :jm_implmentsCollidableInterface)
            (do
            (break true))
            (do
            (break false)))))

(set jproto (table/setproto @{:java-type "CollidableInterfaceLayerProcessor" :java-interfaces [] :jm_processAt jm_processAt :types_jm_processAt_3 ["Any" "AllBinaryLayerManager" "AllBinaryLayer" "INT" ]  :jm_processAt_3 jm_processAt :jm_isProcessorLayer jm_isProcessorLayer :types_jm_isProcessorLayer_1 ["Any" "AllBinaryLayer" ]  :jm_isProcessorLayer_1 jm_isProcessorLayer} LayerProcessor/jproto))


