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
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))

# Java class BasicColorArrayIndexer
(var jproto nil)
(var jnew_1 nil)
(var jm_next nil)
(var jm_get nil)
(var jm_getBasicColorArray nil)

    
(set jnew_1 (fn jnew_1 [_basicColorArray]
    (var this (JR/constructorTable @{:jclass "BasicColorArrayIndexer" :jname "org.allbinary.graphics.color.BasicColorArrayIndexer" :f_basicColorArray nil :f_circularIndexUtil nil} jproto))
    
    
        (set (this :f_basicColorArray) _basicColorArray)
        (set (this :f_circularIndexUtil) (CircularIndexUtil/jm_createInstance (length (this :f_basicColorArray))))
    this))
    
(set jm_next (fn jm_next [this]
        (JR/invoke (this :f_circularIndexUtil) :jm_next)))
    
(set jm_get (fn jm_get [this]
        ((this :f_basicColorArray) (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))))
    
(set jm_getBasicColorArray (fn jm_getBasicColorArray [this]
        (this :f_basicColorArray)))

(set jproto @{:java-type "BasicColorArrayIndexer" :java-interfaces [] :jm_next jm_next :jm_next_0 jm_next :jm_get jm_get :jm_get_0 jm_get :jm_getBasicColorArray jm_getBasicColorArray :jm_getBasicColorArray_0 jm_getBasicColorArray})


