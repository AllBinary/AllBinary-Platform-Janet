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

# Java class PathGenerator
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getInstanceNoCache nil)
(var jm_createList nil)
(var jm_create nil)
(var jm_createN nil)
(var jm_isValid nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_SINGLETON)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathGenerator"} jproto))
    this))
    
(set jm_init (fn jm_init [this _geographicMapInterface _totalPaths]
    nil))
    
(set jm_getInstanceNoCache (fn jm_getInstanceNoCache [this _geographicMapInterface _pathFindingInfo _totalPaths]
    (label jreturn
        (var _geographicMapCellPositionBasicArrayList (:jm_create this _geographicMapInterface _pathFindingInfo _totalPaths))
        (return jreturn _geographicMapCellPositionBasicArrayList))))
    
(set jm_createList (fn jm_createList [this _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths]
        (error (JR/newException "RuntimeException"))))
    
(set jm_create (fn jm_create [this _geographicMapInterface _pathFindingInfo _totalPaths]
    (label jreturn
        (var _startPathFindingNodeList (:jm_getStartPathFindingNodeList _pathFindingInfo))
        (var _endPathFindingNodeList (:jm_getEndPathFindingNodeList _pathFindingInfo))
        (var _geographicPathFinderInterface (:jm_getPathFinder _pathFindingInfo))
        (var _geographicMapCellPositionBasicArrayList (:jm_searchTotalPath _geographicPathFinderInterface _startPathFindingNodeList _endPathFindingNodeList _totalPaths))
        (return jreturn _geographicMapCellPositionBasicArrayList))))
    
(set jm_createN (fn jm_createN [this _geographicMapInterface _pathFindingInfo _totalPaths _multipassState]
    (label jreturn
        (var _startPathFindingNodeList (:jm_getStartPathFindingNodeList _pathFindingInfo))
        (var _endPathFindingNodeList (:jm_getEndPathFindingNodeList _pathFindingInfo))
        (var _geographicPathFinderInterface (:jm_getPathFinder _pathFindingInfo))
        (var _geographicMapCellPositionBasicArrayList (:jm_searchTotalPathN _geographicPathFinderInterface _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState))
        (return jreturn _geographicMapCellPositionBasicArrayList))))
    
(set jm_isValid (fn jm_isValid [this _pathList _geographicMapCellHistory]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:jm_init jm_init :jm_getInstanceNoCache jm_getInstanceNoCache :jm_createList jm_createList :jm_create jm_create :jm_createN jm_createN :jm_isValid jm_isValid})


