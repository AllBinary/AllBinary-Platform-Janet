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
# package org.allbinary.graphics.color

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class BasicColorSetUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_setBasicColorP nil)
(var jm_setBasicColorP3 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BasicColorSetUtil" :jname "org.allbinary.graphics.color.BasicColorSetUtil"} jproto))
    this))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _graphics _basicColor]
        (JR/invoke _graphics :jm_setColor (JR/invoke _basicColor :jm_intValue))))
    
(set jm_setBasicColorP3 (fn jm_setBasicColorP3 [this _graphics _basicColor _value]
        (JR/invoke _graphics :jm_setColor _value)))

(set jproto @{:java-type "BasicColorSetUtil" :java-interfaces [] :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_2 ["Any" "Graphics" "BasicColor" ]  :jm_setBasicColorP_2 jm_setBasicColorP :jm_setBasicColorP3 jm_setBasicColorP3 :types_jm_setBasicColorP3_3 ["Any" "Graphics" "BasicColor" "INT" ]  :jm_setBasicColorP3_3 jm_setBasicColorP3})


