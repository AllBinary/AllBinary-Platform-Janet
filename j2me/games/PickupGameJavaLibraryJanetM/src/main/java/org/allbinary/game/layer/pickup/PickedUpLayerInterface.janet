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
# package org.allbinary.game.layer.pickup

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/layer/LayerInterface :as LayerInterface)

# Java class PickedUpLayerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getPickedUpLayerInterfaceFactoryInterface nil)
(var jm_setPickedUp nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PickedUpLayerInterface" :jname "org.allbinary.game.layer.pickup.PickedUpLayerInterface"} jproto))
    this))

    
(set jm_getPickedUpLayerInterfaceFactoryInterface (fn jm_getPickedUpLayerInterfaceFactoryInterface [this]
    (error (JR/newException "AbstractMethodError" "getPickedUpLayerInterfaceFactoryInterface"))))
    
(set jm_setPickedUp (fn jm_setPickedUp [this]
    (error (JR/newException "AbstractMethodError" "setPickedUp"))))

(set jproto @{:java-type "PickedUpLayerInterface" :java-interfaces ["LayerInterface" ] :jm_getPickedUpLayerInterfaceFactoryInterface jm_getPickedUpLayerInterfaceFactoryInterface :jm_getPickedUpLayerInterfaceFactoryInterface_0 jm_getPickedUpLayerInterfaceFactoryInterface :jm_setPickedUp jm_setPickedUp :jm_setPickedUp_0 jm_setPickedUp})


