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
# package org.allbinary.logic.system.hardware.components

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class Component
(var jproto nil)
(var jnew_1 nil)
(var jm_toString nil)

    
(set jnew_1 (fn jnew_1 [_componentName]
    (var this (JR/constructorTable @{:jclass "Component" :jname "org.allbinary.logic.system.hardware.components.Component" :f_name nil} jproto))
    
        (set (this :f_name) _componentName)
    this))
    
(set jm_toString (fn jm_toString [this]
        (this :f_name)))

(set jproto @{:java-type "Component" :java-interfaces [] :jm_toString jm_toString :jm_toString_0 jm_toString})


