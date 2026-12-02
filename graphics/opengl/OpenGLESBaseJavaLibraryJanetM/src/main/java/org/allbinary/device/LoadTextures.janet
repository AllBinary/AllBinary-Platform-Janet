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
# package org.allbinary.device

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class LoadTextures
(var jproto nil)
(var jnew_0 nil)
(var jm_load nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LoadTextures" :jname "org.allbinary.device.LoadTextures"} jproto))
    this))

    
(set jm_load (fn jm_load [this _gl]
    nil))

(set jproto @{:java-type "LoadTextures" :java-interfaces [] :jm_load jm_load :types_jm_load_1 ["Any" "GL10" ]  :jm_load_1 jm_load})


