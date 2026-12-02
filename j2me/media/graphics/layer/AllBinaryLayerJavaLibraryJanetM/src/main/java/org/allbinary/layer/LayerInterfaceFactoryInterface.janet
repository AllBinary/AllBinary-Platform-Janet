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
# package org.allbinary.layer

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class LayerInterfaceFactoryInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getNextInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LayerInterfaceFactoryInterface" :jname "org.allbinary.layer.LayerInterfaceFactoryInterface"} jproto))
    this))

    
(set jm_getNextInstance (fn jm_getNextInstance [this _hashtable _x _y _z]
    (error (JR/newException "AbstractMethodError" "getNextInstance"))))

(set jproto @{:java-type "LayerInterfaceFactoryInterface" :java-interfaces [] :jm_getNextInstance jm_getNextInstance :types_jm_getNextInstance_4 ["Any" "ABHashtable" "INT" "INT" "INT" ]  :jm_getNextInstance_4 jm_getNextInstance})


