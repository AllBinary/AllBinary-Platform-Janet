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
# package org.allbinary.logic

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ABHashMap/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/ABHashMap" "jnew_0" args))
(defn- ABHashtable/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/ABHashtable" "jnew_0" args))
(defn- ABStack/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/ABStack" "jnew_0" args))
(defn- ABVector/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/ABVector" "jnew_0" args))

#ActualPlatform
# Java class StdUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createStack nil)
(var jm_createVector nil)
(var jm_createHashtable nil)
(var jm_createHashMap nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "StdUtil" :jname "org.allbinary.logic.StdUtil" :f_EMPTY_VECTOR nil :f_NULL_TABLE nil :f_NULL_MAP nil} jproto))
    (put this :f_EMPTY_VECTOR (JR/invoke this :jm_createVector))
    (put this :f_NULL_TABLE (JR/invoke this :jm_createHashtable))
    (put this :f_NULL_MAP (JR/invoke this :jm_createHashMap))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_createStack (fn jm_createStack [this]
        (ABStack/jnew_0)))
    
(set jm_createVector (fn jm_createVector [this]
        (ABVector/jnew_0)))
    
(set jm_createHashtable (fn jm_createHashtable [this]
        (ABHashtable/jnew_0)))
    
(set jm_createHashMap (fn jm_createHashMap [this]
        (ABHashMap/jnew_0)))

(set jproto @{:java-type "StdUtil" :java-interfaces [] :jm_createStack jm_createStack :jm_createStack_0 jm_createStack :jm_createVector jm_createVector :jm_createVector_0 jm_createVector :jm_createHashtable jm_createHashtable :jm_createHashtable_0 jm_createHashtable :jm_createHashMap jm_createHashMap :jm_createHashMap_0 jm_createHashMap})


