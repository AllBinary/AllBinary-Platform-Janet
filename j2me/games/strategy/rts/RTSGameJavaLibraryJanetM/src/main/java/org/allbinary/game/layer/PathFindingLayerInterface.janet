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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/game/combat/destroy/DestroyableInterface :as DestroyableInterface)
(import ../../../../org/allbinary/game/identification/GroupInterfaceCompositeInterface :as GroupInterfaceCompositeInterface)
(import ../../../../org/allbinary/game/input/GameKeyEventSourceInterface :as GameKeyEventSourceInterface)
(import ../../../../org/allbinary/game/layer/waypoint/WaypointLayerInterface :as WaypointLayerInterface)

# Java class PathFindingLayerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getEndGeographicMapCellPositionList nil)
(var jm_shouldHandleStartSameAsEnd nil)
(var jm_getGeographicMapCellPositionArea nil)
(var jm_getHudPaintable nil)
(var jm_handleCost nil)
(var jm_getParentLayer nil)
(var jm_getRTSLayer2LogHelper nil)
(var jm_setTarget nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFindingLayerInterface"} jproto))
    this))

    
(set jm_getEndGeographicMapCellPositionList (fn jm_getEndGeographicMapCellPositionList [this]
    (error (JR/newException "AbstractMethodError" "getEndGeographicMapCellPositionList"))))
    
(set jm_shouldHandleStartSameAsEnd (fn jm_shouldHandleStartSameAsEnd [this]
    (error (JR/newException "AbstractMethodError" "shouldHandleStartSameAsEnd"))))
    
(set jm_getGeographicMapCellPositionArea (fn jm_getGeographicMapCellPositionArea [this]
    (error (JR/newException "AbstractMethodError" "getGeographicMapCellPositionArea"))))
    
(set jm_getHudPaintable (fn jm_getHudPaintable [this]
    (error (JR/newException "AbstractMethodError" "getHudPaintable"))))
    
(set jm_handleCost (fn jm_handleCost [this _ownerLayer]
    (error (JR/newException "AbstractMethodError" "handleCost"))))
    
(set jm_getParentLayer (fn jm_getParentLayer [this]
    (error (JR/newException "AbstractMethodError" "getParentLayer"))))
    
(set jm_getRTSLayer2LogHelper (fn jm_getRTSLayer2LogHelper [this]
    (error (JR/newException "AbstractMethodError" "getRTSLayer2LogHelper"))))
    
(set jm_setTarget (fn jm_setTarget [this _targetGameLayer]
    (error (JR/newException "AbstractMethodError" "setTarget"))))

(set jproto @{:jm_getEndGeographicMapCellPositionList jm_getEndGeographicMapCellPositionList :jm_shouldHandleStartSameAsEnd jm_shouldHandleStartSameAsEnd :jm_getGeographicMapCellPositionArea jm_getGeographicMapCellPositionArea :jm_getHudPaintable jm_getHudPaintable :jm_handleCost jm_handleCost :jm_getParentLayer jm_getParentLayer :jm_getRTSLayer2LogHelper jm_getRTSLayer2LogHelper :jm_setTarget jm_setTarget})


