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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./PathFindingNodeCostInfoFactoryBaseInterface :as PathFindingNodeCostInfoFactoryBaseInterface)

# Java class PathFindingNodeCostInfoFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance_4 nil)
(var jm_getInstance_2 nil)
(var jm_getTotalCost nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFindingNodeCostInfoFactoryInterface"} jproto))
    this))

    
(set jm_getInstance_4 (fn jm_getInstance_4 [this _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd]
    (error (JR/newException "AbstractMethodError" "getInstance"))))
    
(set jm_getInstance_2 (fn jm_getInstance_2 [this _comingFromGeographicMapCellPosition _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "getInstance"))))
    
(set jm_getTotalCost (fn jm_getTotalCost [this _comingFromGeographicMapCellPosition _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "getTotalCost"))))

(set jproto @{:jm_getInstance_4 jm_getInstance_4 :jm_getInstance_2 jm_getInstance_2 :jm_getTotalCost jm_getTotalCost})


