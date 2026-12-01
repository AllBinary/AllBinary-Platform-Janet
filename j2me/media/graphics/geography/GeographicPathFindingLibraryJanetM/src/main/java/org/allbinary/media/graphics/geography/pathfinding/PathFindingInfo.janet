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
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(defn- PathFindingNodeCostInfoFactoryBase/jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE [& args] (JR/call jfile "./PathFindingNodeCostInfoFactoryBase" "jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE" args))
(defn- GeographicPathFinderBase/jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE [& args] (JR/call jfile "./GeographicPathFinderBase" "jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE" args))

# Java class PathFindingInfo
(var jproto nil)
(var jcell_NULL_PATH_FINDING_INFO :jnone)
(var jstatic_NULL_PATH_FINDING_INFO nil)
(var jsetstatic_NULL_PATH_FINDING_INFO nil)
(var jnew_3 nil)
(var jm_getStartPathFindingNodeList nil)
(var jm_getEndPathFindingNodeList nil)
(var jm_getPathFinder nil)
(var jm_addStartPathFindingNode nil)
(var jm_addEndPathFindingNode nil)
(var jm_setPathFinder nil)
(var jm_getPathFindingNodeCostInfoFactoryInterface nil)

(set jstatic_NULL_PATH_FINDING_INFO (fn jstatic_NULL_PATH_FINDING_INFO []
  (when (= jcell_NULL_PATH_FINDING_INFO :jnone) (set jcell_NULL_PATH_FINDING_INFO (jnew_3 (PathFindingNodeCostInfoFactoryBase/jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE) (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)) (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))))
  jcell_NULL_PATH_FINDING_INFO))
(set jsetstatic_NULL_PATH_FINDING_INFO (fn jsetstatic_NULL_PATH_FINDING_INFO [value] (set jcell_NULL_PATH_FINDING_INFO value)))

    
(set jnew_3 (fn jnew_3 [_pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList]
    (var this (table/setproto @{:jclass "PathFindingInfo" :f_pathFinder nil :f_startPathFindingNodeList nil :f_endPathFindingNodeList nil :f_pathFindingNodeCostInfoFactoryInterface nil} jproto))
    (put this :f_pathFinder (GeographicPathFinderBase/jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE))
    
    
    
        (set (this :f_pathFindingNodeCostInfoFactoryInterface) _pathFindingNodeCostInfoFactoryInterface)
        (set (this :f_startPathFindingNodeList) _startPathFindingNodeList)
        (set (this :f_endPathFindingNodeList) _endPathFindingNodeList)
    this))
    
(set jm_getStartPathFindingNodeList (fn jm_getStartPathFindingNodeList [this]
    (label jreturn
        (return jreturn (this :f_startPathFindingNodeList)))))
    
(set jm_getEndPathFindingNodeList (fn jm_getEndPathFindingNodeList [this]
    (label jreturn
        (return jreturn (this :f_endPathFindingNodeList)))))
    
(set jm_getPathFinder (fn jm_getPathFinder [this]
    (label jreturn
        (return jreturn (this :f_pathFinder)))))
    
(set jm_addStartPathFindingNode (fn jm_addStartPathFindingNode [this _startPathFindingNode]
        (:jm_add (this :f_startPathFindingNodeList) _startPathFindingNode)))
    
(set jm_addEndPathFindingNode (fn jm_addEndPathFindingNode [this _endPathFindingNode]
        (:jm_add (this :f_endPathFindingNodeList) _endPathFindingNode)))
    
(set jm_setPathFinder (fn jm_setPathFinder [this _pathFinder]
        (set (this :f_pathFinder) _pathFinder)))
    
(set jm_getPathFindingNodeCostInfoFactoryInterface (fn jm_getPathFindingNodeCostInfoFactoryInterface [this]
    (label jreturn
        (return jreturn (this :f_pathFindingNodeCostInfoFactoryInterface)))))

(set jproto @{:jm_getStartPathFindingNodeList jm_getStartPathFindingNodeList :jm_getEndPathFindingNodeList jm_getEndPathFindingNodeList :jm_getPathFinder jm_getPathFinder :jm_addStartPathFindingNode jm_addStartPathFindingNode :jm_addEndPathFindingNode jm_addEndPathFindingNode :jm_setPathFinder jm_setPathFinder :jm_getPathFindingNodeCostInfoFactoryInterface jm_getPathFindingNodeCostInfoFactoryInterface})


