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
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(import ./PathFindingNode :as PathFindingNode)

# Java class PathFindingNodeCost
(var jproto nil)
(var jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY :jnone)
(var jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY nil)
(var jsetstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY nil)
(var jnew_3 nil)
(var jm_getPathFindingNodeCostInfo nil)
(var jm_setPathFindingNodeCostInfo nil)
(var jm_compareTo nil)
(var jm_toString nil)

(set jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (fn jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY []
  (when (= jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY :jnone) (set jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (seq [jindex1 :range [0 0]] (array/new-filled 0 nil))))
  jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY))
(set jsetstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (fn jsetstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY [value] (set jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY value)))

    
(set jnew_3 (fn jnew_3 [_parent _geographicMapCellPosition _pathFindingNodeCostInfo]
    (var this (table/setproto @{:jclass "PathFindingNodeCost" :f_commonSeps nil :f_pathFindingNodeCostInfoP nil} jproto))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    
        (JR/superInit this (PathFindingNode/jnew_2 _parent _geographicMapCellPosition))
        (set (this :f_pathFindingNodeCostInfoP) _pathFindingNodeCostInfo)
        (if (nil? (this :f_geographicMapCellPosition))
            (do
            (error (JR/newException "Exception" "No GeographicMapCellPosition"))))
        (if (nil? (:jm_getPathFindingNodeCostInfo this))
            (do
            (error (JR/newException "Exception" "No PathFindingNodeCostInfo"))))
    this))
    
(set jm_getPathFindingNodeCostInfo (fn jm_getPathFindingNodeCostInfo [this]
    (label jreturn
        (return jreturn (this :f_pathFindingNodeCostInfoP)))))
    
(set jm_setPathFindingNodeCostInfo (fn jm_setPathFindingNodeCostInfo [this _pathFindingNodeCostInfo]
        (set (this :f_pathFindingNodeCostInfoP) _pathFindingNodeCostInfo)))
    
(set jm_compareTo (fn jm_compareTo [this _pathFindingNodeCost]
    (label jreturn
        (return jreturn (:jm_compareTo (this :f_pathFindingNodeCostInfoP) (_pathFindingNodeCost :f_pathFindingNodeCostInfoP))))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (JR/className this))
        (:jm_append _stringBuffer ((CommonLabels/jm_getInstance) :f_COLON_SEP))
        (:jm_append _stringBuffer (:jm_toString (:jm_getPathFindingNodeCostInfo this)))
        (:jm_append _stringBuffer " Path: ")
        (:jm_append _stringBuffer (JR/toString (this :f_geographicMapCellPosition)))
        (var _pathFindingNode (this :f_parent))
        (do
            (while (not (nil? _pathFindingNode))
                (do
            (:jm_append _stringBuffer (JR/toString (_pathFindingNode :f_geographicMapCellPosition)))
            (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
            (set _pathFindingNode (_pathFindingNode :f_parent)))))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto (table/setproto @{:jm_getPathFindingNodeCostInfo jm_getPathFindingNodeCostInfo :jm_setPathFindingNodeCostInfo jm_setPathFindingNodeCostInfo :jm_compareTo jm_compareTo :jm_toString jm_toString} PathFindingNode/jproto))


