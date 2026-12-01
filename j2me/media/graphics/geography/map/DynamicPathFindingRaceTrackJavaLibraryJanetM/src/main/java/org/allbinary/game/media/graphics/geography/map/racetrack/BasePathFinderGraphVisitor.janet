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
# package org.allbinary.game.media.graphics.geography.map.racetrack

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../../../../../org/allbinary/media/graphics/geography/pathfinding/PathFinderGraphVisitorBase :as PathFinderGraphVisitorBase)

# Java class BasePathFinderGraphVisitor
(var jproto nil)
(var jnew_4 nil)
(var jm_visit nil)
(var jm_fixPath nil)
(var jm_isValid nil)
(var jm_getInvalidReason nil)

    
(set jnew_4 (fn jnew_4 [_geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight]
    (var this (table/setproto @{:jclass "BasePathFinderGraphVisitor" :f_geographicMapInterface nil :f_edgeMinimum 0 :f_minPathWeight 0 :f_maxPathWeight 0} jproto))
    
    
    
    
    (JR/superInit this (PathFinderGraphVisitorBase/jnew_0))
        (set (this :f_geographicMapInterface) _geographicMapInterface)
        (set (this :f_edgeMinimum) _edgeMinimum)
        (set (this :f_minPathWeight) _minPathWeight)
        (set (this :f_maxPathWeight) _maxPathWeight)
    this))
    
(set jm_visit (fn jm_visit [this _graph _startPathFindingNodeList _endPathFindingNodeList]
    nil))
    
(set jm_fixPath (fn jm_fixPath [this _startPathFindingNodeList _endPathFindingNodeList _pathList]
        (do
            (var _index (JR/i32 (- (:jm_size _startPathFindingNodeList) 1)))
            (while (>= _index 0)
                (do
            (var _startPathFindingNode (:jm_get _startPathFindingNodeList _index))
            (:jm_remove _pathList (_startPathFindingNode :f_geographicMapCellPosition))
            (:jm_addAt _pathList 0 (_startPathFindingNode :f_geographicMapCellPosition)))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_isValid (fn jm_isValid [this _graphPath]
    (label jreturn
        (if (and (and (> (JR/className (:jm_getEdgeList _graphPath)) (this :f_edgeMinimum)) (< (:jm_getWeight _graphPath) (this :f_maxPathWeight))) (> (:jm_getWeight _graphPath) (this :f_minPathWeight)))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_getInvalidReason (fn jm_getInvalidReason [this _graphPath]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (if (< (JR/className (:jm_getEdgeList _graphPath)) (this :f_edgeMinimum))
            (do
            (:jm_append _stringBuffer (string "Ignoring Small: " (JR/str (JR/className (:jm_getEdgeList _graphPath)))))))
        (if (<= (:jm_getWeight _graphPath) (this :f_minPathWeight))
            (do
            (:jm_append _stringBuffer (string " Low Weighted Path: " (JR/str (:jm_getWeight _graphPath))))))
        (if (>= (:jm_getWeight _graphPath) (this :f_maxPathWeight))
            (do
            (:jm_append _stringBuffer (string " To High Weighted Path: " (JR/str (:jm_getWeight _graphPath))))))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto (table/setproto @{:jm_visit jm_visit :jm_fixPath jm_fixPath :jm_isValid jm_isValid :jm_getInvalidReason jm_getInvalidReason} PathFinderGraphVisitorBase/jproto))


