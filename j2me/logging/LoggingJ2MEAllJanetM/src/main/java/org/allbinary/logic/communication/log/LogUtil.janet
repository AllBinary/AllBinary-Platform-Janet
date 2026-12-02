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
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../../java/lang/System :as System)
(import ../../../../../java/lang/Integer :as Integer)
(defn- LogFormatUtil/jm_getInstance [& args] (JR/call jfile "./LogFormatUtil" "jm_getInstance" args))

#ActualPlatform
# Java class LogUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_putL nil)
(var jm_putF nil)
(var jm_putFS nil)
(var jm_put nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LogUtil" :jname "org.allbinary.logic.communication.log.LogUtil" :f_logFormatUtil nil :f_LOG_SUCCESS nil} jproto))
    (put this :f_logFormatUtil (LogFormatUtil/jm_getInstance))
    (put this :f_LOG_SUCCESS "org.allbinary: ")
    this))
    
(set jm_putL (fn jm_putL [this _log]
        (var _specialMessage (JR/invoke _log :jm_getSpecialMessage))
        (var _anyType (JR/invoke _log :jm_getObject))
        (var _functionName (JR/invoke _log :jm_getFunctionName))
        (var _exception (JR/invoke _log :jm_getThrowable))
        (JR/invoke this :jm_put _specialMessage _anyType _functionName _exception)))
    
(set jm_putF (fn jm_putF [this _specialMessage _anyType _functionName]
        (var _className ((CommonStrings/jm_getInstance) :f_EMPTY))
        (if (not (nil? (JR/invoke (JR/classOf _anyType) :jm_getName)))
            (do
            (set _className (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invoke (JR/classOf _anyType) :jm_getName)) :jm_append ((CommonSeps/jm_getInstance) :f_COLON)) :jm_append (Integer/jm_toHexString (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode _anyType))) :jm_toString))))
        (var _message (JR/invoke (this :f_logFormatUtil) :jm_getS _className _functionName _specialMessage))
        (prin (this :f_LOG_SUCCESS))
        (print _message)))
    
(set jm_putFS (fn jm_putFS [this _specialMessage _className _functionName]
        (var _message (JR/invoke (this :f_logFormatUtil) :jm_getS _className _functionName _specialMessage))
        (prin (this :f_LOG_SUCCESS))
        (print _message)))
    
(set jm_put (fn jm_put [this _specialMessage _anyType _functionName _exception]
        (var _className ((CommonStrings/jm_getInstance) :f_EMPTY))
        (if (not (nil? (JR/invoke (JR/classOf _anyType) :jm_getName)))
            (do
            (var _hashCodeValue (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode _anyType))
            (var _hexString (Integer/jm_toHexString _hashCodeValue))
            (set _className (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invoke (JR/classOf _anyType) :jm_getName)) :jm_append ((CommonSeps/jm_getInstance) :f_COLON)) :jm_append _hexString) :jm_toString))))
        (var _message (JR/invoke (this :f_logFormatUtil) :jm_get _className _functionName _specialMessage _exception))
        (prin (this :f_LOG_SUCCESS))
        (print _message)))

(set jproto @{:java-type "LogUtil" :java-interfaces [] :jm_putL jm_putL :types_jm_putL_1 ["Any" "Log" ]  :jm_putL_1 jm_putL :jm_putF jm_putF :types_jm_putF_3 ["Any" "String" "Any" "String" ]  :jm_putF_3 jm_putF :jm_putFS jm_putFS :types_jm_putFS_3 ["Any" "String" "String" "String" ]  :jm_putFS_3 jm_putFS :jm_put jm_put :types_jm_put_4 ["Any" "String" "Any" "String" "Any" ]  :jm_put_4 jm_put})


