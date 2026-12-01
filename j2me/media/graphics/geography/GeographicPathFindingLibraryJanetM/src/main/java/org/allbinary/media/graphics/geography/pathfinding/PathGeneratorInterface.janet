# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

# Java class PathGeneratorInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_createList nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathGeneratorInterface"} jproto))
    this))

    
(set jm_createList (fn jm_createList [this _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths]
    (error (JR/newException "AbstractMethodError" "createList"))))

(set jproto @{:jm_createList jm_createList})


