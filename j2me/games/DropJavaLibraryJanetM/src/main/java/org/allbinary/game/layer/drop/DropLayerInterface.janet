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
# package org.allbinary.game.layer.drop

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/layer/LayerInterface :as LayerInterface)

# Java class DropLayerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getDroppedLayer nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DropLayerInterface" :jname "org.allbinary.game.layer.drop.DropLayerInterface"} jproto))
    this))

    
(set jm_getDroppedLayer (fn jm_getDroppedLayer [this]
    (error (JR/newException "AbstractMethodError" "getDroppedLayer"))))

(set jproto @{:java-type "DropLayerInterface" :java-interfaces ["LayerInterface" ] :jm_getDroppedLayer jm_getDroppedLayer :jm_getDroppedLayer_0 jm_getDroppedLayer})


