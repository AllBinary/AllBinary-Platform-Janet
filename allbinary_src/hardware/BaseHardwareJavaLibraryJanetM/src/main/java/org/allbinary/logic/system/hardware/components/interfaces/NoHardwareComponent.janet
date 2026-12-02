# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class NoHardwareComponent
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_compareTo nil)
(var jm_toString nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NoHardwareComponent" :jname "org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_compareTo (fn jm_compareTo [this _componentInterface]
        (if (= this _componentInterface)
            (do
            (break true)))
        (break false)))
    
(set jm_toString (fn jm_toString [this]
        ((StringUtil/jm_getInstance) :f_NULL_STRING)))

(set jproto @{:java-type "NoHardwareComponent" :java-interfaces ["HardwareComponentInterface" ] :jm_compareTo jm_compareTo :types_jm_compareTo_1 ["Any" "HardwareComponentInterface" ]  :jm_compareTo_1 jm_compareTo :jm_toString jm_toString :jm_toString_0 jm_toString})


