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
# package org.allbinary.logic

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/util/Vector :as Vector)

# Java class VectorUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getSize nil)
(var jm_elementAt nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "VectorUtil" :jname "org.allbinary.logic.VectorUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getSize (fn jm_getSize [this _anyType]
        (var _vector _anyType)
        (JR/invoke _vector :jm_size)))
    
(set jm_elementAt (fn jm_elementAt [this _anyType _index]
        (var _vector _anyType)
        (JR/invoke _vector :jm_elementAt _index)))

(set jproto @{:java-type "VectorUtil" :java-interfaces [] :jm_getSize jm_getSize :types_jm_getSize_1 ["Any" "Any" ]  :jm_getSize_1 jm_getSize :jm_elementAt jm_elementAt :types_jm_elementAt_2 ["Any" "Any" "INT" ]  :jm_elementAt_2 jm_elementAt})


