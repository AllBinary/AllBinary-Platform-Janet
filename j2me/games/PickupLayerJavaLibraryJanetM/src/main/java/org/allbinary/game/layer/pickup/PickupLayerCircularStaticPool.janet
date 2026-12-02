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
(import ../../../../../org/allbinary/layer/AllBinaryLayerCircularPool :as AllBinaryLayerCircularPool)

# Java class PickupLayerCircularStaticPool
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getInstanceXYZ nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PickupLayerCircularStaticPool" :jname "org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool"} jproto))
    (JR/initReceiver this AllBinaryLayerCircularPool/jproto AllBinaryLayerCircularPool/jnew_0)
    this))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jm_getInstanceXYZ (fn jm_getInstanceXYZ [this _pickedUpLayerInterfaceFactoryInterface _x _y _z]
        (var _pickupLayer (JR/invoke this :jm_getNextInstance))
        (JR/invoke _pickupLayer :jm_initXYZ _x _y _z)
        (JR/invoke _pickupLayer :jm_init _pickedUpLayerInterfaceFactoryInterface (JR/invoke _pickedUpLayerInterfaceFactoryInterface :jm_getAnimationInterface))
        _pickupLayer))

(set jproto (table/setproto @{:java-type "PickupLayerCircularStaticPool" :java-interfaces [] :jm_getInstanceXYZ jm_getInstanceXYZ :types_jm_getInstanceXYZ_4 ["Any" "PickedUpLayerInterfaceFactoryInterface" "INT" "INT" "INT" ]  :jm_getInstanceXYZ_4 jm_getInstanceXYZ} AllBinaryLayerCircularPool/jproto))


