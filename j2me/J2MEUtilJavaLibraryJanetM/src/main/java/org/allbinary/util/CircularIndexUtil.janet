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
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))

# Java class CircularIndexUtil
(var jproto nil)
(var jcell_NULL_CIRCULAR_INDEX_UTIL :jnone)
(var jstatic_NULL_CIRCULAR_INDEX_UTIL nil)
(var jsetstatic_NULL_CIRCULAR_INDEX_UTIL nil)
(var jnew_2 nil)
(var jm_next nil)
(var jm_previous nil)
(var jm_setIndex nil)
(var jm_getIndex nil)
(var jm_createInstance nil)
(var jm_createInstanceAt nil)
(var jm_setSize nil)
(var jm_getSize nil)
(var jm_toString nil)

(set jstatic_NULL_CIRCULAR_INDEX_UTIL (fn jstatic_NULL_CIRCULAR_INDEX_UTIL []
  (when (= jcell_NULL_CIRCULAR_INDEX_UTIL :jnone) (set jcell_NULL_CIRCULAR_INDEX_UTIL (jnew_2 0 0)))
  jcell_NULL_CIRCULAR_INDEX_UTIL))
(set jsetstatic_NULL_CIRCULAR_INDEX_UTIL (fn jsetstatic_NULL_CIRCULAR_INDEX_UTIL [value] (set jcell_NULL_CIRCULAR_INDEX_UTIL value)))

    
(set jnew_2 (fn jnew_2 [_index _size]
    (var this (JR/constructorTable @{:jclass "CircularIndexUtil" :jname "org.allbinary.util.CircularIndexUtil" :f_index 0 :f_lastIndex 0 :f_size 0} jproto))
    (put this :f_index 0)
    (put this :f_lastIndex 0)
    (put this :f_size 0)
        (JR/invoke this :jm_setSize _size)
        (JR/invoke this :jm_setIndex _index)
    this))
    
(set jm_next (fn jm_next [this]
        (if (>= (this :f_index) (this :f_lastIndex))
            (do
            (set (this :f_index) 0))
            (do
            (set (this :f_index) (JR/i32 (+ (this :f_index) 1)))))
        (this :f_index)))
    
(set jm_previous (fn jm_previous [this]
        (if (< (this :f_index) 1)
            (do
            (set (this :f_index) (this :f_lastIndex)))
            (do
            (set (this :f_index) (JR/i32 (- (this :f_index) 1)))))
        (this :f_index)))
    
(set jm_setIndex (fn jm_setIndex [this _index]
        (if (> _index (this :f_lastIndex))
            (do
            (break)))
        (set (this :f_index) _index)))
    
(set jm_getIndex (fn jm_getIndex [this]
        (this :f_index)))
    
(set jm_createInstance (fn jm_createInstance [_max]
        (jnew_2 0 _max)))
    
(set jm_createInstanceAt (fn jm_createInstanceAt [_index _max]
        (jnew_2 _index _max)))
    
(set jm_setSize (fn jm_setSize [this _size]
        (set (this :f_size) _size)
        (set (this :f_lastIndex) (JR/i32 (- _size 1)))
        (set (this :f_index) 0)))
    
(set jm_getSize (fn jm_getSize [this]
        (this :f_size)))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonLabels/jm_getInstance) :f_INDEX_LABEL)) :jm_appendint (this :f_index)) :jm_append "lastIndex: ") :jm_appendint (this :f_lastIndex)) :jm_append "size: ") :jm_appendint (this :f_size)) :jm_toString)))

(set jproto @{:java-type "CircularIndexUtil" :java-interfaces [] :jm_next jm_next :jm_next_0 jm_next :jm_previous jm_previous :jm_previous_0 jm_previous :jm_setIndex jm_setIndex :jm_setIndex_1 jm_setIndex :jm_getIndex jm_getIndex :jm_getIndex_0 jm_getIndex :jm_setSize jm_setSize :jm_setSize_1 jm_setSize :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_toString jm_toString :jm_toString_0 jm_toString})


