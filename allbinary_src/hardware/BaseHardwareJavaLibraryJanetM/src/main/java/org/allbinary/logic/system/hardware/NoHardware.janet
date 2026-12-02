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
# package org.allbinary.logic.system.hardware

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- NoHardwareComponent/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/hardware/components/interfaces/NoHardwareComponent" "jm_getInstance" args))

# Java class NoHardware
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getComponent nil)
(var jm_toString nil)
(var jm_compareTo nil)
(var jm_difference nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NoHardware" :jname "org.allbinary.logic.system.hardware.NoHardware"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getComponent (fn jm_getComponent [this _index]
        (NoHardwareComponent/jm_getInstance)))
    
(set jm_toString (fn jm_toString [this]
        "No Hardware"))
    
(set jm_compareTo (fn jm_compareTo [this _hardwareInterface]
        true))
    
(set jm_difference (fn jm_difference [this _hardwareInterface]
        ((StdUtil/jm_getInstance) :f_NULL_TABLE)))

(set jproto @{:java-type "NoHardware" :java-interfaces ["HardwareInterface" ] :jm_getComponent jm_getComponent :jm_getComponent_1 jm_getComponent :jm_toString jm_toString :jm_toString_0 jm_toString :jm_compareTo jm_compareTo :types_jm_compareTo_1 ["Any" "HardwareInterface" ]  :jm_compareTo_1 jm_compareTo :jm_difference jm_difference :types_jm_difference_1 ["Any" "HardwareInterface" ]  :jm_difference_1 jm_difference})


