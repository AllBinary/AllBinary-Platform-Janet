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
# package org.allbinary.util

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/util/Enumeration :as Enumeration)
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "./BasicArrayListD" "jnew_0" args))

#ArkTs does not have this.  So this is for the ArkTs build.
# Java class EnumerationUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_hasMoreElements nil)
(var jm_nextElement nil)
(var jm_getAsArray nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "EnumerationUtil" :jname "org.allbinary.util.EnumerationUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_hasMoreElements (fn jm_hasMoreElements [this _enumeration]
        (JR/invoke _enumeration :jm_hasMoreElements)))
    
(set jm_nextElement (fn jm_nextElement [this _enumeration]
        (JR/invoke _enumeration :jm_nextElement)))
    
(set jm_getAsArray (fn jm_getAsArray [this _enumeration]
        (var _basicArrayList (BasicArrayListD/jnew_0))
        (do
            (while (JR/invoke this :jm_hasMoreElements _enumeration)
                (do
            (JR/invoke _basicArrayList :jm_add (JR/invoke this :jm_nextElement _enumeration)))))
        (JR/invoke _basicArrayList :jm_toArray)))

(set jproto @{:java-type "EnumerationUtil" :java-interfaces [] :jm_hasMoreElements jm_hasMoreElements :types_jm_hasMoreElements_1 ["Any" "Enumeration" ]  :jm_hasMoreElements_1 jm_hasMoreElements :jm_nextElement jm_nextElement :types_jm_nextElement_1 ["Any" "Enumeration" ]  :jm_nextElement_1 jm_nextElement :jm_getAsArray jm_getAsArray :types_jm_getAsArray_1 ["Any" "Enumeration" ]  :jm_getAsArray_1 jm_getAsArray})


