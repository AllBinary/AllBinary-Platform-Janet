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
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../java/lang/Integer :as Integer)

# Java class RaceTrackGeographicMapInterfaceFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getLevelInstance nil)
(var jm_getTrackInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackGeographicMapInterfaceFactoryInterface"} jproto))
    this))

    
(set jm_getLevelInstance (fn jm_getLevelInstance [this _id]
    (error (JR/newException "AbstractMethodError" "getLevelInstance"))))
    
(set jm_getTrackInstance (fn jm_getTrackInstance [this _id]
    (error (JR/newException "AbstractMethodError" "getTrackInstance"))))

(set jproto @{:jm_getLevelInstance jm_getLevelInstance :jm_getTrackInstance jm_getTrackInstance})


