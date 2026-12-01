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
# package org.allbinary.game.input.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- DropCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" "jm_getInstance" args))

# Java class NullRTSGameLayerPositionFinder
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getLayerInterface nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "NullRTSGameLayerPositionFinder"} jproto))
    this))
    
(set jm_getLayerInterface (fn jm_getLayerInterface [this _geographicMapCellPosition]
    (label jreturn
        (var _layerInterface (:jm_getLayerInterface (DropCellPositionHistory/jm_getInstance) _geographicMapCellPosition))
        (return jreturn _layerInterface))))

(set jproto @{:jm_getLayerInterface jm_getLayerInterface})


