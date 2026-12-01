# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
(import ./CustomMapGeneratorBaseFactory :as CustomMapGeneratorBaseFactory)
(defn- CustomMapGenerator/jnew_1 [& args] (JR/call jfile "./CustomMapGenerator" "jnew_1" args))

# Java class CustomMapGeneratorFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_create nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "CustomMapGeneratorFactory"} jproto))
    (JR/superInit this (CustomMapGeneratorBaseFactory/jnew_0))
    this))

    
(set jm_create (fn jm_create [this _raceTrackGeographicMap]
    (label jreturn
        (return jreturn (CustomMapGenerator/jnew_1 _raceTrackGeographicMap)))))

(set jproto (table/setproto @{:jm_create jm_create} CustomMapGeneratorBaseFactory/jproto))


