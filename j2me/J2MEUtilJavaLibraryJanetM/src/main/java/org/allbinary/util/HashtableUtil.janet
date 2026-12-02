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
# package org.allbinary.util

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/util/Enumeration :as Enumeration)
(defn- EnumerationUtil/jm_getInstance [& args] (JR/call jfile "./EnumerationUtil" "jm_getInstance" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "./BasicArrayListS" "jnew_1" args))

# Java class HashtableUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_putAll nil)
(var jm_getKeysAsArray nil)
(var jm_getKeysAsList nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HashtableUtil" :jname "org.allbinary.util.HashtableUtil" :f_enumerationUtil nil} jproto))
    (put this :f_enumerationUtil (EnumerationUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_putAll (fn jm_putAll [this _fromHashtable _hashtable]
        (var _enumeration (JR/invoke _fromHashtable :jm_keys))
        (var _keyCanBeNull nil)
        (var _valueCanBeNull nil)
        (do
            (while (JR/invoke (this :f_enumerationUtil) :jm_hasMoreElements _enumeration)
                (do
            (set _keyCanBeNull (JR/invoke (this :f_enumerationUtil) :jm_nextElement _enumeration))
            (set _valueCanBeNull (JR/invoke _hashtable :jm_get _keyCanBeNull))
            (if (nil? _valueCanBeNull)
                (do
                nil)
                (do
                (JR/invoke _hashtable :jm_put _keyCanBeNull _valueCanBeNull))))))))
    
(set jm_getKeysAsArray (fn jm_getKeysAsArray [this _hashtable]
        (var _objectArray (array/new-filled (JR/invoke _hashtable :jm_size) nil))
        (var _index 0)
        (var _enumeration (JR/invoke _hashtable :jm_keys))
        (do
            (while (JR/invoke (this :f_enumerationUtil) :jm_hasMoreElements _enumeration)
                (do
            (set (_objectArray (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold)) (JR/invoke (this :f_enumerationUtil) :jm_nextElement _enumeration)))))
        _objectArray))
    
(set jm_getKeysAsList (fn jm_getKeysAsList [this _hashtable]
        (var _list (BasicArrayListS/jnew_1 (JR/invoke _hashtable :jm_size)))
        (var _enumeration (JR/invoke _hashtable :jm_keys))
        (do
            (while (JR/invoke (this :f_enumerationUtil) :jm_hasMoreElements _enumeration)
                (do
            (JR/invoke _list :jm_add (JR/invoke (this :f_enumerationUtil) :jm_nextElement _enumeration)))))
        _list))

(set jproto @{:java-type "HashtableUtil" :java-interfaces [] :jm_putAll jm_putAll :types_jm_putAll_2 ["Any" "ABHashtable" "ABHashtable" ]  :jm_putAll_2 jm_putAll :jm_getKeysAsArray jm_getKeysAsArray :types_jm_getKeysAsArray_1 ["Any" "ABHashtable" ]  :jm_getKeysAsArray_1 jm_getKeysAsArray :jm_getKeysAsList jm_getKeysAsList :types_jm_getKeysAsList_1 ["Any" "ABHashtable" ]  :jm_getKeysAsList_1 jm_getKeysAsList})


