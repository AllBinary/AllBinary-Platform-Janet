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
# package org.allbinary

(import ../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ../../java/lang/System :as System)
(import ../../java/lang/Float :as Float)
(import ../../java/lang/Double :as Double)
(import ../../java/lang/ClassLoader :as ClassLoader)

#J2SE
# Java class TsUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_longBitsToDouble nil)
(var jm_intBitsToFloat nil)
(var jm_hashCode_1 nil)
(var jm_waitFor nil)
(var jm_getRecord nil)
(var jm_compareTo nil)
(var jm_equalIgnoreCase nil)
(var jm_equalsNotstring nil)
(var jm_getClassClassLoader nil)
(var jm_toNumberFromChar nil)
(var jm_toNumber nil)
(var jm_getByteArray nil)
(var jm_isItemListener nil)
(var jm_gc nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TsUtil" :jname "org.allbinary.TsUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_longBitsToDouble (fn jm_longBitsToDouble [this _bits]
        (Double/jm_longBitsToDouble _bits)))
    
(set jm_intBitsToFloat (fn jm_intBitsToFloat [this _bits]
        (Float/jm_intBitsToFloat _bits)))
    
(set jm_hashCode_1 (fn jm_hashCode_1 [this _anyType]
        (JR/invoke _anyType :jm_hashCode)))
    
(set jm_waitFor (fn jm_waitFor [this _any _timeoutMillis]
        (var _anyType _any)
        (JR/wait _anyType _timeoutMillis)))
    
(set jm_getRecord (fn jm_getRecord [this _anyType _recordId]
        (var _recordStore _anyType)
        (var _data nil)
        (do
            (set _data (JR/tagArray "B" (array/new-filled (JR/invoke _recordStore :jm_getRecordSize _recordId) 0)))
            (JR/invoke _recordStore :jm_getRecord _recordId _data 0))
        (if (< (length _data) 1) ((NullUtil/jm_getInstance) :f_NULL_BYTE_ARRAY) _data)))
    
(set jm_compareTo (fn jm_compareTo [this _a _b]
        (JR/compareTo _a _b)))
    
(set jm_equalIgnoreCase (fn jm_equalIgnoreCase [this _a _b]
        (JR/equalsIgnoreCase _a _b)))
    
(set jm_equalsNotstring (fn jm_equalsNotstring [this _anyType _object2]
        (= _anyType _object2)))
    
(set jm_getClassClassLoader (fn jm_getClassClassLoader [this _anyType]
        (JR/invoke (JR/classOf _anyType) :jm_getClassLoader)))
    
(set jm_toNumberFromChar (fn jm_toNumberFromChar [this _value]
        _value))
    
(set jm_toNumber (fn jm_toNumber [this _value]
        _value))
    
(set jm_getByteArray (fn jm_getByteArray [this _string]
        (JR/getBytes _string)))
    
(set jm_isItemListener (fn jm_isItemListener [this _owner]
        (if (JR/instanceOf _owner "Form")
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_gc (fn jm_gc [this]
        (System/jm_gc)))

(set jproto @{:java-type "TsUtil" :java-interfaces [] :jm_longBitsToDouble jm_longBitsToDouble :jm_longBitsToDouble_1 jm_longBitsToDouble :jm_intBitsToFloat jm_intBitsToFloat :jm_intBitsToFloat_1 jm_intBitsToFloat :jm_hashCode_1 jm_hashCode_1 :types_jm_hashCode_1 ["Any" "Any" ]  :jm_waitFor jm_waitFor :types_jm_waitFor_2 ["Any" "Any" "LONG" ]  :jm_waitFor_2 jm_waitFor :jm_getRecord jm_getRecord :types_jm_getRecord_2 ["Any" "Any" "INT" ]  :jm_getRecord_2 jm_getRecord :jm_compareTo jm_compareTo :types_jm_compareTo_2 ["Any" "String" "String" ]  :jm_compareTo_2 jm_compareTo :jm_equalIgnoreCase jm_equalIgnoreCase :types_jm_equalIgnoreCase_2 ["Any" "String" "String" ]  :jm_equalIgnoreCase_2 jm_equalIgnoreCase :jm_equalsNotstring jm_equalsNotstring :types_jm_equalsNotstring_2 ["Any" "Any" "Any" ]  :jm_equalsNotstring_2 jm_equalsNotstring :jm_getClassClassLoader jm_getClassClassLoader :types_jm_getClassClassLoader_1 ["Any" "Any" ]  :jm_getClassClassLoader_1 jm_getClassClassLoader :jm_toNumberFromChar jm_toNumberFromChar :jm_toNumberFromChar_1 jm_toNumberFromChar :jm_toNumber jm_toNumber :jm_toNumber_1 jm_toNumber :jm_getByteArray jm_getByteArray :types_jm_getByteArray_1 ["Any" "String" ]  :jm_getByteArray_1 jm_getByteArray :jm_isItemListener jm_isItemListener :types_jm_isItemListener_1 ["Any" "Displayable" ]  :jm_isItemListener_1 jm_isItemListener :jm_gc jm_gc :jm_gc_0 jm_gc})


