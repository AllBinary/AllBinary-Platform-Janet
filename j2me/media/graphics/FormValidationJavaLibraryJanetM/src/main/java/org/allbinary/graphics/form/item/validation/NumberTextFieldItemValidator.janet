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
# package org.allbinary.graphics.form.item.validation

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/logic/control/validate/ValidatorBase :as ValidatorBase)
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../../../java/lang/Integer :as Integer)
(import ../../../../../../java/lang/Boolean :as Boolean)

# Java class NumberTextFieldItemValidator
(var jproto nil)
(var jnew_4 nil)
(var jm_isNumberValid nil)
(var jm_toNumberVector nil)
(var jm_isValid nil)
(var jm_toList nil)

    
(set jnew_4 (fn jnew_4 [_textFieldItem _maxChars _min _max]
    (var this (JR/constructorTable @{:jclass "NumberTextFieldItemValidator" :jname "org.allbinary.graphics.form.item.validation.NumberTextFieldItemValidator" :f_textFieldItem nil :f_min 0 :f_max 0 :f_maxChars 0} jproto))
    (JR/initReceiver this ValidatorBase/jproto ValidatorBase/jnew_0)
    
    
    
    
        (set (this :f_textFieldItem) _textFieldItem)
        (set (this :f_min) _min)
        (set (this :f_max) _max)
        (set (this :f_maxChars) _maxChars)
    this))
    
(set jm_isNumberValid (fn jm_isNumberValid [this _value]
        ((BooleanFactory/jm_getInstance) :f_TRUE)))
    
(set jm_toNumberVector (fn jm_toNumberVector [this _value]
        (BasicArrayListD/jnew_0)))
    
(set jm_isValid (fn jm_isValid [this]
        (var _result ((BooleanFactory/jm_getInstance) :f_TRUE))
        (var _string (JR/invoke (this :f_textFieldItem) :jm_getString))
        (var _textLength (length _string))
        (if (and (> _textLength 0) (< _textLength (this :f_maxChars)))
            (do
            (try
                (do
                (Integer/jm_parseInt (JR/invoke (this :f_textFieldItem) :jm_getString)))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (set _result ((BooleanFactory/jm_getInstance) :f_FALSE))))))
            (do
            (if (< _textLength 1)
                (do
                (set _result ((BooleanFactory/jm_getInstance) :f_FALSE)))
                (if (> _textLength (this :f_maxChars))
                (do
                (set _result ((BooleanFactory/jm_getInstance) :f_FALSE)))))))
        _result))
    
(set jm_toList (fn jm_toList [this]
        (var _list (BasicArrayListD/jnew_0))
        (var _string (JR/invoke (this :f_textFieldItem) :jm_getString))
        (var _textLength (length _string))
        (var _label (JR/invoke (this :f_textFieldItem) :jm_getLabel))
        (var _name (JR/substring _label 0 (JR/i32 (- (length _label) 2))))
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _stringMaker (StringMaker/jnew_0))
        (if (and (> _textLength 0) (< _textLength (this :f_maxChars)))
            (do
            (try
                (do
                (var _number (JR/invoke _smallIntegerSingletonFactory :jm_createInstance (Integer/jm_parseInt (JR/invoke (this :f_textFieldItem) :jm_getString))))
                (if (> (JR/invoke _number :jm_intValue) (this :f_min))
                    (do
                    (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                    (JR/invoke _list :jm_add (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append _name) :jm_append " is to small") :jm_toString)))
                    (if (> (JR/invoke _number :jm_intValue) (this :f_max))
                    (do
                    (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                    (JR/invoke _list :jm_add (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append _name) :jm_append " is to large") :jm_toString))))))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                (JR/invoke _list :jm_add (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append _name) :jm_append " is not a number") :jm_toString))))))
            (do
            (if (< _textLength 1)
                (do
                (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                (JR/invoke _list :jm_add (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append _name) :jm_append " is to short") :jm_toString)))
                (if (> _textLength (this :f_maxChars))
                (do
                (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
                (JR/invoke _list :jm_add (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append _name) :jm_append " is to long") :jm_toString)))))))
        _list))

(set jproto (table/setproto @{:java-type "NumberTextFieldItemValidator" :java-interfaces [] :jm_isNumberValid jm_isNumberValid :types_jm_isNumberValid_1 ["Any" "Integer" ]  :jm_isNumberValid_1 jm_isNumberValid :jm_toNumberVector jm_toNumberVector :types_jm_toNumberVector_1 ["Any" "Integer" ]  :jm_toNumberVector_1 jm_toNumberVector :jm_isValid jm_isValid :jm_isValid_0 jm_isValid :jm_toList jm_toList :jm_toList_0 jm_toList} ValidatorBase/jproto))


