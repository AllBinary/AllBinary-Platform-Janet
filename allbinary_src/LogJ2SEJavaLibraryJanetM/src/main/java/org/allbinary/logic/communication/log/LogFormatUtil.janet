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
# package org.allbinary.logic.communication.log

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ExceptionUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/exception/ExceptionUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- TimeStampUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeStampUtil" "jm_getInstance" args))

#ActualPlatform
# Java class LogFormatUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)
(var jm_getS nil)
(var jm_getF nil)
(var jm_getO nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LogFormatUtil" :jname "org.allbinary.logic.communication.log.LogFormatUtil" :f_timeStampUtil nil :f_commonSeps nil :f_NONE nil :f_LOG_ERROR nil :f_EMPTY nil :f_STACK_TRACE nil :f_TIME nil :f_CLASS_NAME nil :f_FUNCTION_CALL nil :f_SPECIAL_MESSAGE nil :f_stringUtil nil :f_exceptionUtil nil :f_nullUtil nil} jproto))
    (put this :f_timeStampUtil (TimeStampUtil/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_NONE "None")
    (put this :f_LOG_ERROR "\nLog-Error: ")
    (put this :f_EMPTY "Empty")
    (put this :f_STACK_TRACE "\nStack Trace: ")
    (put this :f_TIME "Time: ")
    (put this :f_CLASS_NAME ((this :f_commonSeps) :f_SPACE))
    (put this :f_FUNCTION_CALL ((CommonLabels/jm_getInstance) :f_COLON_SEP))
    (put this :f_SPECIAL_MESSAGE "> ")
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_exceptionUtil (ExceptionUtil/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    this))
    
(set jm_get (fn jm_get [this _className _functionName _specialMessage _exception]
        (var _stringBuffer (JR/invoke this :jm_getF _className _functionName))
        (JR/invoke _stringBuffer :jm_append (JR/invoke this :jm_getO _exception))
        (JR/invoke _stringBuffer :jm_append (this :f_SPECIAL_MESSAGE))
        (JR/invoke _stringBuffer :jm_append _specialMessage)
        (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_NEW_LINE))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_getS (fn jm_getS [this _className _functionName _specialMessage]
        (var _stringBuffer (JR/invoke this :jm_getF _className _functionName))
        (JR/invoke _stringBuffer :jm_append (this :f_SPECIAL_MESSAGE))
        (JR/invoke _stringBuffer :jm_append _specialMessage)
        (JR/invoke _stringBuffer :jm_append ((this :f_commonSeps) :f_NEW_LINE))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_getF (fn jm_getF [this _className _functionName]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (this :f_TIME))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_timeStampUtil) :jm_getAsString))
        (JR/invoke _stringBuffer :jm_append (this :f_CLASS_NAME))
        (JR/invoke _stringBuffer :jm_append _className)
        (JR/invoke _stringBuffer :jm_append (this :f_FUNCTION_CALL))
        (JR/invoke _stringBuffer :jm_append _functionName)
        _stringBuffer))
    
(set jm_getO (fn jm_getO [this _exception]
        (if (not= _exception ((this :f_nullUtil) :f_NULL_OBJECT))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append (this :f_LOG_ERROR))
            (var _exceptionAsString (JR/toString _exception))
            (JR/invoke _stringBuffer :jm_append _exceptionAsString)
            (JR/invoke _stringBuffer :jm_append (this :f_STACK_TRACE))
            (if (not= _exception ((this :f_nullUtil) :f_NULL_OBJECT))
                (do
                (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_exceptionUtil) :jm_getStackTrace _exception)))
                (do
                (JR/invoke _stringBuffer :jm_append ((this :f_stringUtil) :f_NULL_STRING))))
            (break (JR/invoke _stringBuffer :jm_toString)))
            (do
            (break ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))))

(set jproto @{:java-type "LogFormatUtil" :java-interfaces [] :jm_get jm_get :types_jm_get_4 ["Any" "String" "String" "String" "Any" ]  :jm_get_4 jm_get :jm_getS jm_getS :types_jm_getS_3 ["Any" "String" "String" "String" ]  :jm_getS_3 jm_getS :jm_getF jm_getF :types_jm_getF_2 ["Any" "String" "String" ]  :jm_getF_2 jm_getF :jm_getO jm_getO :types_jm_getO_1 ["Any" "Any" ]  :jm_getO_1 jm_getO})


