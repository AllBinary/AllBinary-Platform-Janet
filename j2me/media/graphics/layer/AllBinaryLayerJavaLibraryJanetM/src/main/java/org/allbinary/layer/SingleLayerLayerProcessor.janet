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
# package org.allbinary.layer

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./LayerProcessor :as LayerProcessor)
(defn- SingleLayerLayerManager/jnew_0 [& args] (JR/call jfile "./SingleLayerLayerManager" "jnew_0" args))

# Java class SingleLayerLayerProcessor
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SingleLayerLayerProcessor" :jname "org.allbinary.layer.SingleLayerLayerProcessor"} jproto))
        (JR/initReceiver this LayerProcessor/jproto LayerProcessor/jnew_1 (SingleLayerLayerManager/jnew_0))
    this))
    
(set jm_process (fn jm_process [this _allBinaryLayerManager]
        (var _layerManager (JR/invoke this :jm_getLayerManager))
        (JR/invoke this :jm_processAt _allBinaryLayerManager (JR/invoke _layerManager :jm_getLayerAt 0) 0)))

(set jproto (table/setproto @{:java-type "SingleLayerLayerProcessor" :java-interfaces [] :jm_process jm_process :types_jm_process_1 ["Any" "AllBinaryLayerManager" ]  :jm_process_1 jm_process} LayerProcessor/jproto))


