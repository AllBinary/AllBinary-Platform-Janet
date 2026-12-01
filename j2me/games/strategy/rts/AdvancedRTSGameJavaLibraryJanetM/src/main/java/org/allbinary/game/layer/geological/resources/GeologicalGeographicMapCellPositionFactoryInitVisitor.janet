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

# Java class GeologicalGeographicMapCellPositionFactoryInitVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeologicalGeographicMapCellPositionFactoryInitVisitor"} jproto))
    this))

    
(set jm_visit (fn jm_visit [this _tiledLayer _cellPosition]
        (var _geologicalGeographicMapCellPosition _cellPosition)
        (JR/className (:jm_getGeologicalResource _geologicalGeographicMapCellPosition))))

(set jproto @{:jm_visit jm_visit})


