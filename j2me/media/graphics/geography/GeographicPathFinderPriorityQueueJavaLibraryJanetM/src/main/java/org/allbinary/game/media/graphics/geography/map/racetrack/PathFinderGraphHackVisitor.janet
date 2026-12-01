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
(import ./BasePathFinderGraphVisitor :as BasePathFinderGraphVisitor)

#1.4.2
# Java class PathFinderGraphHackVisitor
(var jproto nil)
(var jnew_4 nil)
(var jm_visit nil)
(var jm_fixStart nil)
(var jm_fixEnd nil)
(var jm_fixOverPassEdges nil)
(var jm_fixPath nil)
(var jm_removeOverPassEdges nil)
(var jm_isValid nil)

    
(set jnew_4 (fn jnew_4 [_geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight]
    (var this (table/setproto @{:jclass "PathFinderGraphHackVisitor"} jproto))
        (JR/superInit this (BasePathFinderGraphVisitor/jnew_4 _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight))
    this))
    
(set jm_visit (fn jm_visit [this _graph _startPathFindingNodeList _endPathFindingNodeList]
        (:jm_fixStart this _graph _startPathFindingNodeList)
        (:jm_fixEnd this _graph _endPathFindingNodeList)
        (:jm_fixOverPassEdges this _graph)))
    
(set jm_fixStart (fn jm_fixStart [this _graph _startPathFindingNodeList]
    nil))
    
(set jm_fixEnd (fn jm_fixEnd [this _graph _endPathFindingNodeList]
    nil))
    
(set jm_fixOverPassEdges (fn jm_fixOverPassEdges [this _graph]
    nil))
    
(set jm_fixPath (fn jm_fixPath [this _startPathFindingNodeList _endPathFindingNodeList _pathList]
    nil))
    
(set jm_removeOverPassEdges (fn jm_removeOverPassEdges [this _pathList]
    nil))
    
(set jm_isValid (fn jm_isValid [this _graphPath]
    (label jreturn
        (return jreturn false))))

(set jproto (table/setproto @{:jm_visit jm_visit :jm_fixStart jm_fixStart :jm_fixEnd jm_fixEnd :jm_fixOverPassEdges jm_fixOverPassEdges :jm_fixPath jm_fixPath :jm_removeOverPassEdges jm_removeOverPassEdges :jm_isValid jm_isValid} BasePathFinderGraphVisitor/jproto))


