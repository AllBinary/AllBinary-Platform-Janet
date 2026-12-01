# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class TopViewCharacterBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_terrainEvent nil)
(var jm_terrainMove nil)
(var jm_hasSolidBlock nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TopViewCharacterBehavior"} jproto))
    this))

    
(set jm_terrainEvent (fn jm_terrainEvent [this _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellPosition]
    nil))
    
(set jm_terrainMove (fn jm_terrainMove [this _layer _geographicMapInterfaceArray _x _y]
    nil))
    
(set jm_hasSolidBlock (fn jm_hasSolidBlock [this _geographicMapInterfaceArray _geographicMapCellTypeArray]
    (label jreturn
        (var _size (length _geographicMapInterfaceArray))
        (var _basicTopViewGeographicMapCellTypeFactory nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _basicTopViewGeographicMapCellTypeFactory (JR/className (_geographicMapInterfaceArray _index)))
            (if (JR/className (_basicTopViewGeographicMapCellTypeFactory :f_BLOCK_CELL_TYPE))
                (do
                (return jreturn true))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn false))))

(set jproto @{:jm_terrainEvent jm_terrainEvent :jm_terrainMove jm_terrainMove :jm_hasSolidBlock jm_hasSolidBlock})


