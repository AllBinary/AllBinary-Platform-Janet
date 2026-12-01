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
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- PathFindingNodeCostInfoData/jm_getInstance [& args] (JR/call jfile "./PathFindingNodeCostInfoData" "jm_getInstance" args))

# Java class PathFindingNodeCostInfo
(var jproto nil)
(var jnew_2 nil)
(var jm_setCostToEnd nil)
(var jm_setTotalCost nil)
(var jm_setCalculatedTotalCost nil)
(var jm_setCostFromStart nil)
(var jm_addCostFromStart nil)
(var jm_compareTo nil)
(var jm_toString nil)

    
(set jnew_2 (fn jnew_2 [_costFromStart _costToGoal]
    (var this (table/setproto @{:jclass "PathFindingNodeCostInfo" :f_pathFindingNodeCostInfoData nil :f_costFromStartP 0 :f_costToEndP 0 :f_totalCostP 0} jproto))
    (put this :f_pathFindingNodeCostInfoData (PathFindingNodeCostInfoData/jm_getInstance))
    
    
    
        (set (this :f_costFromStartP) _costFromStart)
        (set (this :f_costToEndP) _costToGoal)
        (:jm_setCalculatedTotalCost this)
    this))
    
(set jm_setCostToEnd (fn jm_setCostToEnd [this _costToEnd]
        (set (this :f_costToEndP) _costToEnd)))
    
(set jm_setTotalCost (fn jm_setTotalCost [this _totalCost]
        (set (this :f_totalCostP) _totalCost)))
    
(set jm_setCalculatedTotalCost (fn jm_setCalculatedTotalCost [this]
        (set (this :f_totalCostP) (+ (this :f_costFromStartP) (this :f_costToEndP)))
        (if (> (this :f_totalCostP) ((this :f_pathFindingNodeCostInfoData) :f_MAX_NODE_COST))
            (do
            (error (JR/newException "Exception" "Max Cost Exceeded"))))))
    
(set jm_setCostFromStart (fn jm_setCostFromStart [this _cost]
        (set (this :f_costFromStartP) _cost)))
    
(set jm_addCostFromStart (fn jm_addCostFromStart [this _cost]
        (set (this :f_costFromStartP) (+ (this :f_costFromStartP) _cost))))
    
(set jm_compareTo (fn jm_compareTo [this _pathFindingNodeCostInfo]
    (label jreturn
        (if (< (this :f_totalCostP) (_pathFindingNodeCostInfo :f_totalCostP))
            (do
            (return jreturn (JR/i32 (- 1))))
            (if (> (this :f_totalCostP) (_pathFindingNodeCostInfo :f_totalCostP))
            (do
            (return jreturn 1))))
        (return jreturn 0))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (JR/className this))
        (:jm_append _stringBuffer ((CommonLabels/jm_getInstance) :f_COLON_SEP))
        (:jm_append _stringBuffer "CostFromStart: ")
        (:jm_appendlong _stringBuffer (this :f_costFromStartP))
        (:jm_append _stringBuffer " CostToEnd: ")
        (:jm_appendlong _stringBuffer (this :f_costToEndP))
        (:jm_append _stringBuffer " TotalCost: ")
        (:jm_appendlong _stringBuffer (this :f_totalCostP))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto @{:jm_setCostToEnd jm_setCostToEnd :jm_setTotalCost jm_setTotalCost :jm_setCalculatedTotalCost jm_setCalculatedTotalCost :jm_setCostFromStart jm_setCostFromStart :jm_addCostFromStart jm_addCostFromStart :jm_compareTo jm_compareTo :jm_toString jm_toString})


