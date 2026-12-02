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
(import ./LayerManager :as LayerManager)
(defn- LayerManagerNoDebug/jm_getInstance [& args] (JR/call jfile "./LayerManagerNoDebug" "jm_getInstance" args))

# Java class SingleLayerLayerManager
(var jproto nil)
(var jnew_0 nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SingleLayerLayerManager" :jname "org.allbinary.layer.SingleLayerLayerManager"} jproto))
        (JR/initReceiver this LayerManager/jproto LayerManager/jnew_1 (LayerManagerNoDebug/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "SingleLayerLayerManager" :java-interfaces [] } LayerManager/jproto))


