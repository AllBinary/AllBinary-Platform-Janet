#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

# Java class PathFindingNodeCostInfoFactoryBaseInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_create nil)
(var jm_getTotalCost nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFindingNodeCostInfoFactoryBaseInterface"} jproto))
    this))

    
(set jm_create (fn jm_create [this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd]
    (error (JR/newException "AbstractMethodError" "create"))))
    
(set jm_getTotalCost (fn jm_getTotalCost [this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "getTotalCost"))))

(set jproto @{:jm_create jm_create :jm_getTotalCost jm_getTotalCost})


