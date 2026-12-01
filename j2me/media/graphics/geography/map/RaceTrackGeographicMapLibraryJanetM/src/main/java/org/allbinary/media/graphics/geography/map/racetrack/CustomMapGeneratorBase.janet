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
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))

# Java class CustomMapGeneratorBase
(var jproto nil)
(var jnew_0 nil)
(var jm_copyMapIntoCustomMap nil)
(var jm_getCustomMapArray nil)
(var jm_getCustomType nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "CustomMapGeneratorBase"} jproto))
    this))

    
(set jm_copyMapIntoCustomMap (fn jm_copyMapIntoCustomMap [this]
    nil))
    
(set jm_getCustomMapArray (fn jm_getCustomMapArray [this]
    (label jreturn
        (return jreturn ((NullUtil/jm_getInstance) :f_NULL_INT_ARRAY_ARRAY)))))
    
(set jm_getCustomType (fn jm_getCustomType [this _column _row _currentType]
    (label jreturn
        (return jreturn (JR/i32 (- 1))))))

(set jproto @{:jm_copyMapIntoCustomMap jm_copyMapIntoCustomMap :jm_getCustomMapArray jm_getCustomMapArray :jm_getCustomType jm_getCustomType})


