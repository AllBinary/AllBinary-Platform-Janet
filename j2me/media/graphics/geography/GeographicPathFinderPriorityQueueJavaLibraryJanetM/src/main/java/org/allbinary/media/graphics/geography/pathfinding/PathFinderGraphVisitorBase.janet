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

#1.4.2
# Java class PathFinderGraphVisitorBase
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)
(var jm_fixPath nil)
(var jm_isValid nil)
(var jm_getInvalidReason nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFinderGraphVisitorBase"} jproto))
    this))

    
(set jm_visit (fn jm_visit [this _graph _startPathFindingNodeList _endPathFindingNodeList]
        (error (JR/newException "RuntimeException"))))
    
(set jm_fixPath (fn jm_fixPath [this _startPathFindingNodeList _endPathFindingNodeList _pathList]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isValid (fn jm_isValid [this _graphPath]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getInvalidReason (fn jm_getInvalidReason [this _graphPath]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:jm_visit jm_visit :jm_fixPath jm_fixPath :jm_isValid jm_isValid :jm_getInvalidReason jm_getInvalidReason})


