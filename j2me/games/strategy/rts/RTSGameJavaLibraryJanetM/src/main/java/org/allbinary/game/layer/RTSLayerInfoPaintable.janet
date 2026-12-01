# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/graphics/paint/InitUpdatePaintable :as InitUpdatePaintable)
(defn- NullInitUpdatePaintable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" "jm_getInstance" args))

# Java class RTSLayerInfoPaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_update nil)
(var jm_paint nil)
(var jm_updateRTSLayerInfoInit nil)
(var jm_updateRTSLayerInfoSelection nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSLayerInfoPaintable" :f_initUpdatePaintable nil} jproto))
    (put this :f_initUpdatePaintable (NullInitUpdatePaintable/jm_getInstance))
    (JR/superInit this (InitUpdatePaintable/jnew_0))
    this))
    
(set jm_update (fn jm_update [this]
        (:jm_update (this :f_initUpdatePaintable))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_paint (this :f_initUpdatePaintable) _graphics)))
    
(set jm_updateRTSLayerInfoInit (fn jm_updateRTSLayerInfoInit [this _hudPaintable]
        (set (this :f_initUpdatePaintable) _hudPaintable)))
    
(set jm_updateRTSLayerInfoSelection (fn jm_updateRTSLayerInfoSelection [this _hudPaintable]
        (:jm_updateSelectionInfo _hudPaintable)
        (set (this :f_initUpdatePaintable) _hudPaintable)))

(set jproto (table/setproto @{:jm_update jm_update :jm_paint jm_paint :jm_updateRTSLayerInfoInit jm_updateRTSLayerInfoInit :jm_updateRTSLayerInfoSelection jm_updateRTSLayerInfoSelection} InitUpdatePaintable/jproto))


