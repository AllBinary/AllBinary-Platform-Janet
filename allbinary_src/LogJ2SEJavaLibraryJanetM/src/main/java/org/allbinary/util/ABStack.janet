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
(import ../../../java/util/Stack :as Stack)

# Java class ABStack
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ABStack" :jname "org.allbinary.util.ABStack"} jproto))
    (JR/initReceiver this Stack/jproto Stack/jnew_0)
    this))


(set jproto (table/setproto @{:java-type "ABStack" :java-interfaces [] } Stack/jproto))


