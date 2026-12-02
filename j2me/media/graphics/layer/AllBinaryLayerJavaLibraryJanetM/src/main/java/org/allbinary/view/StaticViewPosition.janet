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
# package org.allbinary.view

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./ViewPosition :as ViewPosition)

# Java class StaticViewPosition
(var jproto nil)
(var jnew_3 nil)
(var jm_getX nil)
(var jm_getY nil)
(var jm_getZ nil)

    
(set jnew_3 (fn jnew_3 [_x _y _z]
    (var this (JR/constructorTable @{:jclass "StaticViewPosition" :jname "org.allbinary.view.StaticViewPosition"} jproto))
        (JR/initReceiver this ViewPosition/jproto ViewPosition/jnew_3 _x _y _z)
    this))
    
(set jm_getX (fn jm_getX [this]
        (JR/invoke this :jm_getRawX)))
    
(set jm_getY (fn jm_getY [this]
        (JR/invoke this :jm_getRawY)))
    
(set jm_getZ (fn jm_getZ [this]
        (JR/invoke this :jm_getRawZ)))

(set jproto (table/setproto @{:java-type "StaticViewPosition" :java-interfaces [] :jm_getX jm_getX :jm_getX_0 jm_getX :jm_getY jm_getY :jm_getY_0 jm_getY :jm_getZ jm_getZ :jm_getZ_0 jm_getZ} ViewPosition/jproto))


