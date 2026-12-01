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
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MyRandomFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/game/rand/MyRandomFactory" "jm_getInstance" args))
(defn- GeologicalGeographicMapCellPosition/jnew_7 [& args] (JR/call jfile "./GeologicalGeographicMapCellPosition" "jnew_7" args))
(defn- GeologicalResource/jnew_1 [& args] (JR/call jfile "./GeologicalResource" "jnew_1" args))

# Java class GeologicalGeographicMapCellPositionFactory
(var jproto nil)
(var jnew_1 nil)
(var jm_getInstance nil)

    
(set jnew_1 (fn jnew_1 [_resourcePerMapCellType]
    (var this (table/setproto @{:jclass "GeologicalGeographicMapCellPositionFactory" :f_resourcePerMapCellType nil} jproto))
    
        (set (this :f_resourcePerMapCellType) _resourcePerMapCellType)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _geographicMapInterface _i_column _i_row _columns _rows _width _height]
    (label jreturn
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _resources (JR/i32 (+ ((this :f_resourcePerMapCellType) (:jm_getCell _tiledLayer _i_column _i_row)) (:jm_getAbsoluteNextInt (MyRandomFactory/jm_getInstance) 1000))))
        (return jreturn (GeologicalGeographicMapCellPosition/jnew_7 _i_column _i_row _columns _rows _width _height (GeologicalResource/jnew_1 _resources))))))

(set jproto @{:jm_getInstance jm_getInstance})


