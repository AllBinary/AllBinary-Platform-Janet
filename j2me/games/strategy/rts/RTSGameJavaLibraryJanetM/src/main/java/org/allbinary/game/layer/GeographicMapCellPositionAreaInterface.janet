# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

# Java class GeographicMapCellPositionAreaInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getNextSurroundingGeographicMapCellPosition nil)
(var jm_getOccupyingGeographicMapCellPositionList nil)
(var jm_getSurroundingGeographicMapCellPositionList nil)
(var jm_update nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCellPositionAreaInterface"} jproto))
    this))

    
(set jm_getNextSurroundingGeographicMapCellPosition (fn jm_getNextSurroundingGeographicMapCellPosition [this]
    (error (JR/newException "AbstractMethodError" "getNextSurroundingGeographicMapCellPosition"))))
    
(set jm_getOccupyingGeographicMapCellPositionList (fn jm_getOccupyingGeographicMapCellPositionList [this]
    (error (JR/newException "AbstractMethodError" "getOccupyingGeographicMapCellPositionList"))))
    
(set jm_getSurroundingGeographicMapCellPositionList (fn jm_getSurroundingGeographicMapCellPositionList [this]
    (error (JR/newException "AbstractMethodError" "getSurroundingGeographicMapCellPositionList"))))
    
(set jm_update (fn jm_update [this _geographicMapInterface]
    (error (JR/newException "AbstractMethodError" "update"))))

(set jproto @{:jm_getNextSurroundingGeographicMapCellPosition jm_getNextSurroundingGeographicMapCellPosition :jm_getOccupyingGeographicMapCellPositionList jm_getOccupyingGeographicMapCellPositionList :jm_getSurroundingGeographicMapCellPositionList jm_getSurroundingGeographicMapCellPositionList :jm_update jm_update})


