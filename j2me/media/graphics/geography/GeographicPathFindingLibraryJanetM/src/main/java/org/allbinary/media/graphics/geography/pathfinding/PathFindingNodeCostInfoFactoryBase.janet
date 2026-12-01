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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class PathFindingNodeCostInfoFactoryBase
(var jproto nil)
(var jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE :jnone)
(var jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE nil)
(var jsetstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE nil)
(var jnew_0 nil)
(var jm_create nil)
(var jm_getTotalCost nil)

(set jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (fn jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE []
  (when (= jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE :jnone) (set jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (jnew_0)))
  jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE))
(set jsetstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (fn jsetstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE [value] (set jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFindingNodeCostInfoFactoryBase"} jproto))
    this))

    
(set jm_create (fn jm_create [this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getTotalCost (fn jm_getTotalCost [this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:jm_create jm_create :jm_getTotalCost jm_getTotalCost})


