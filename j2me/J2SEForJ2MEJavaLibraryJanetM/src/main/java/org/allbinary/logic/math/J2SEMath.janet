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
# package org.allbinary.logic.math

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Math :as Math)

# Java class J2SEMath
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_round nil)
(var jm_abs nil)
(var jm_absdouble nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "J2SEMath" :jname "org.allbinary.logic.math.J2SEMath"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_round (fn jm_round [this _value]
        (math/round _value)))
    
(set jm_abs (fn jm_abs [this _value]
        (if (< _value 0) (- _value) _value)))
    
(set jm_absdouble (fn jm_absdouble [this _value]
        (if (< _value 0) (- _value) _value)))

(set jproto @{:java-type "J2SEMath" :java-interfaces [] :jm_round jm_round :jm_round_1 jm_round :jm_abs jm_abs :jm_abs_1 jm_abs :jm_absdouble jm_absdouble :jm_absdouble_1 jm_absdouble})


