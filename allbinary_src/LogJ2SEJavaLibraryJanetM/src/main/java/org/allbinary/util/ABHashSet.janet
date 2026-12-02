# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/util/HashSet :as HashSet)

# Java class ABHashSet
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ABHashSet" :jname "org.allbinary.util.ABHashSet"} jproto))
    (JR/initReceiver this HashSet/jproto HashSet/jnew_0)
    this))


(set jproto (table/setproto @{:java-type "ABHashSet" :java-interfaces [] } HashSet/jproto))


