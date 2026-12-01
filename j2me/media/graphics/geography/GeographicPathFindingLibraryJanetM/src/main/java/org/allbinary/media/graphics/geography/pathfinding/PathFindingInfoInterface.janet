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

# Java class PathFindingInfoInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getStartPathFindingNodeList nil)
(var jm_getEndPathFindingNodeList nil)
(var jm_getPathFinder nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathFindingInfoInterface"} jproto))
    this))

    
(set jm_getStartPathFindingNodeList (fn jm_getStartPathFindingNodeList [this]
    (error (JR/newException "AbstractMethodError" "getStartPathFindingNodeList"))))
    
(set jm_getEndPathFindingNodeList (fn jm_getEndPathFindingNodeList [this]
    (error (JR/newException "AbstractMethodError" "getEndPathFindingNodeList"))))
    
(set jm_getPathFinder (fn jm_getPathFinder [this]
    (error (JR/newException "AbstractMethodError" "getPathFinder"))))

(set jproto @{:jm_getStartPathFindingNodeList jm_getStartPathFindingNodeList :jm_getEndPathFindingNodeList jm_getEndPathFindingNodeList :jm_getPathFinder jm_getPathFinder})


