# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../org/allbinary/logic/util/event/AllBinaryEventObject :as AllBinaryEventObject)
(defn- NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER [& args] (JR/call jfile "./NullPathFindingLayer" "jstatic_NULL_PATH_FINDING_LAYER" args))

# Java class RTSLayerEvent
(var jproto nil)
(var jnew_1 nil)
(var jm_toString nil)
(var jm_getRtsLayer nil)
(var jm_setRtsLayer nil)

    
(set jnew_1 (fn jnew_1 [_rtsLayer]
    (var this (table/setproto @{:jclass "RTSLayerEvent" :f_rtsLayer nil} jproto))
    (put this :f_rtsLayer (NullPathFindingLayer/jstatic_NULL_PATH_FINDING_LAYER))
        (JR/superInit this (AllBinaryEventObject/jnew_1 _rtsLayer))
    this))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "RTSLayerEvent: \n")
        (:jm_append _stringBuffer "RTSLayer: ")
        (:jm_append _stringBuffer (:jm_toString (:jm_getRtsLayer this)))
        (return jreturn (:jm_toString _stringBuffer)))))
    
(set jm_getRtsLayer (fn jm_getRtsLayer [this]
    (label jreturn
        (return jreturn (this :f_rtsLayer)))))
    
(set jm_setRtsLayer (fn jm_setRtsLayer [this _rtsLayer]
        (set (this :f_rtsLayer) _rtsLayer)))

(set jproto (table/setproto @{:jm_toString jm_toString :jm_getRtsLayer jm_getRtsLayer :jm_setRtsLayer jm_setRtsLayer} AllBinaryEventObject/jproto))


