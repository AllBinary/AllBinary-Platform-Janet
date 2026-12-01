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
(import ./PathFindingNodeCostInfoFactoryBase :as PathFindingNodeCostInfoFactoryBase)
(defn- PathFindingNodeCostInfo/jnew_2 [& args] (JR/call jfile "./PathFindingNodeCostInfo" "jnew_2" args))

# Java class PathFindingNodeCostInfoFactory
(var jproto nil)
(var jnew_1 nil)
(var jm_create nil)
(var jm_getInstance_4 nil)
(var jm_getInstance_2 nil)
(var jm_getTotalCost nil)

    
(set jnew_1 (fn jnew_1 [_max]
    (var this (table/setproto @{:jclass "PathFindingNodeCostInfoFactory" :f_pathFindingNodeCostInfoAdjacencyList nil} jproto))
    
    (JR/superInit this (PathFindingNodeCostInfoFactoryBase/jnew_0))
        (set (this :f_pathFindingNodeCostInfoAdjacencyList) (seq [jindex1 :range [0 _max]] (array/new-filled _max nil)))
    this))
    
(set jm_create (fn jm_create [this _geographicMapInterface _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd]
        (:jm_getInstance_4 this _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)))
    
(set jm_getInstance_4 (fn jm_getInstance_4 [this _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd]
    (label jreturn
        (var _pathFindingNodeCostInfo (:jm_getInstance_2 this _goingToGeographicMapCellPosition _geographicMapCellPosition))
        (if (nil? _pathFindingNodeCostInfo)
            (do
            (set _pathFindingNodeCostInfo (PathFindingNodeCostInfo/jnew_2 _costFromStart _costToEnd))
            (:jm_setCalculatedTotalCost _pathFindingNodeCostInfo)
            (set (((this :f_pathFindingNodeCostInfoAdjacencyList) (:jm_getId _geographicMapCellPosition)) (:jm_getId _goingToGeographicMapCellPosition)) _pathFindingNodeCostInfo))
            (do
            (:jm_setCostFromStart _pathFindingNodeCostInfo _costFromStart)
            (:jm_setCostToEnd _pathFindingNodeCostInfo _costToEnd)
            (:jm_setCalculatedTotalCost _pathFindingNodeCostInfo)))
        (return jreturn _pathFindingNodeCostInfo))))
    
(set jm_getInstance_2 (fn jm_getInstance_2 [this _goingToFromGeographicMapCellPosition _geographicMapCellPosition]
    (label jreturn
        (return jreturn (((this :f_pathFindingNodeCostInfoAdjacencyList) (:jm_getId _geographicMapCellPosition)) (:jm_getId _goingToFromGeographicMapCellPosition))))))
    
(set jm_getTotalCost (fn jm_getTotalCost [this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition]
    (label jreturn
        (return jreturn ((:jm_getInstance_2 this _comingFromGeographicMapCellPosition _geographicMapCellPosition) :f_totalCostP)))))

(set jproto (table/setproto @{:jm_create jm_create :jm_getInstance_4 jm_getInstance_4 :jm_getInstance_2 jm_getInstance_2 :jm_getTotalCost jm_getTotalCost} PathFindingNodeCostInfoFactoryBase/jproto))


