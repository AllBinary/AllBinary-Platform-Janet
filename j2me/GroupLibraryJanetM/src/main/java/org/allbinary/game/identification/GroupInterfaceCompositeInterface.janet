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
# package org.allbinary.game.identification

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GroupInterfaceCompositeInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getGroupInterface nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GroupInterfaceCompositeInterface" :jname "org.allbinary.game.identification.GroupInterfaceCompositeInterface"} jproto))
    this))

    
(set jm_getGroupInterface (fn jm_getGroupInterface [this]
    (error (JR/newException "AbstractMethodError" "getGroupInterface"))))

(set jproto @{:java-type "GroupInterfaceCompositeInterface" :java-interfaces [] :jm_getGroupInterface jm_getGroupInterface :jm_getGroupInterface_0 jm_getGroupInterface})


