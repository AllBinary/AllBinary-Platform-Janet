# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.graphics.displayable.screen

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class DisplayPointScalar
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_processX nil)
(var jm_processY nil)
(var jm_process nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DisplayPointScalar" :jname "org.allbinary.graphics.displayable.screen.DisplayPointScalar"} jproto))
    this))
    
(set jm_processX (fn jm_processX [this _value]
        _value))
    
(set jm_processY (fn jm_processY [this _value]
        _value))
    
(set jm_process (fn jm_process [this _point]
        _point))

(set jproto @{:java-type "DisplayPointScalar" :java-interfaces [] :jm_processX jm_processX :jm_processX_1 jm_processX :jm_processY jm_processY :jm_processY_1 jm_processY :jm_process jm_process :types_jm_process_1 ["Any" "GPoint" ]  :jm_process_1 jm_process})


