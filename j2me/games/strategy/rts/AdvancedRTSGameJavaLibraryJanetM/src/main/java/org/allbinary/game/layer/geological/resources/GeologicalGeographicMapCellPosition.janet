# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPosition :as GeographicMapCellPosition)

# Java class GeologicalGeographicMapCellPosition
(var jproto nil)
(var jnew_7 nil)
(var jm_getGeologicalResource nil)

    
(set jnew_7 (fn jnew_7 [_column _row _columns _rows _width _height _geologicalResource]
    (var this (table/setproto @{:jclass "GeologicalGeographicMapCellPosition" :f_geologicalResource nil} jproto))
    
        (JR/superInit this (GeographicMapCellPosition/jnew_6 _column _row _columns _rows _width _height))
        (set (this :f_geologicalResource) _geologicalResource)
    this))
    
(set jm_getGeologicalResource (fn jm_getGeologicalResource [this]
    (label jreturn
        (return jreturn (this :f_geologicalResource)))))

(set jproto (table/setproto @{:jm_getGeologicalResource jm_getGeologicalResource} GeographicMapCellPosition/jproto))


