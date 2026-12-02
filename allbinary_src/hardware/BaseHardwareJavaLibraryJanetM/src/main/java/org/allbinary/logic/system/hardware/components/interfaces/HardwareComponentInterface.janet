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
# package org.allbinary.logic.system.hardware.components.interfaces

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class HardwareComponentInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_compareTo nil)
(var jm_toString nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HardwareComponentInterface" :jname "org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface"} jproto))
    this))

    
(set jm_compareTo (fn jm_compareTo [this _componentInterface]
    (error (JR/newException "AbstractMethodError" "compareTo"))))
    
(set jm_toString (fn jm_toString [this]
    (error (JR/newException "AbstractMethodError" "toString"))))

(set jproto @{:java-type "HardwareComponentInterface" :java-interfaces [] :jm_compareTo jm_compareTo :types_jm_compareTo_1 ["Any" "HardwareComponentInterface" ]  :jm_compareTo_1 jm_compareTo :jm_toString jm_toString :jm_toString_0 jm_toString})


