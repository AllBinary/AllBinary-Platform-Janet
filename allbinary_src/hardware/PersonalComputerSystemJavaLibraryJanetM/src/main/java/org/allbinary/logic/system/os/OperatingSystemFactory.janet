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
# package org.allbinary.logic.system.os

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogFactory/jm_getInstanceF [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogFactory" "jm_getInstanceF" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- LogConfigTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory" "jm_getInstance" args))
(defn- LogConfigTypes/jstatic_LOGGING [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes" "jstatic_LOGGING" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- LinuxOperatingSystemFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/os/linux/LinuxOperatingSystemFactory" "jm_getInstance" args))
(defn- SolarisOperatingSystemFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/os/solaris/SolarisOperatingSystemFactory" "jm_getInstance" args))
(defn- WindowsOperatingSystemFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/os/windows/WindowsOperatingSystemFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../../java/lang/System :as System)
(defn- NoOperatingSystem/jstatic_NO_OPERATING_SYSTEM [& args] (JR/call jfile "./NoOperatingSystem" "jstatic_NO_OPERATING_SYSTEM" args))
(defn- OperatingSystems/jm_getInstance [& args] (JR/call jfile "./OperatingSystems" "jm_getInstance" args))
(defn- SystemProperties/jm_getInstance [& args] (JR/call jfile "./SystemProperties" "jm_getInstance" args))

# Java class OperatingSystemFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getOperatingSystemInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OperatingSystemFactory" :jname "org.allbinary.logic.system.os.OperatingSystemFactory" :f_logUtil nil :f_commonStrings nil :f_genericOperatingSystem nil :f_hasDetected false} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_genericOperatingSystem (NoOperatingSystem/jstatic_NO_OPERATING_SYSTEM))
    (put this :f_hasDetected false)
    this))
    
(set jm_getOperatingSystemInstance (fn jm_getOperatingSystemInstance [this]
    (label jreturn
        (try
            (do
            (var _operatingSystems (OperatingSystems/jm_getInstance))
            (var _systemProperties (SystemProperties/jm_getInstance))
            (var _osName (JR/invoke _systemProperties :jm_getName))
            (var _osArch (JR/invoke _systemProperties :jm_getArch))
            (var _osVersion (JR/invoke _systemProperties :jm_getVersion))
            (if (not (this :f_hasDetected))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF (string "osName: " _osName) this ((this :f_commonStrings) :f_GET_INSTANCE))
                (set (this :f_hasDetected) true)
                (if (>= (JR/indexOf _osName (_operatingSystems :f_LINUX)) 0)
                    (do
                    (if (JR/invoke (LogConfigTypes/jstatic_LOGGING) :jm_contains ((LogConfigTypeFactory/jm_getInstance) :f_FACTORYERROR))
                        (do
                        (JR/invoke (this :f_logUtil) :jm_putF "Found a Linux OS" this ((this :f_commonStrings) :f_GET_INSTANCE))))
                    (set (this :f_genericOperatingSystem) (JR/invoke (LinuxOperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance)))
                    (if (>= (JR/indexOf _osName (_operatingSystems :f_WINDOWS)) 0)
                    (do
                    (if (JR/invoke (LogConfigTypes/jstatic_LOGGING) :jm_contains ((LogConfigTypeFactory/jm_getInstance) :f_FACTORYERROR))
                        (do
                        (JR/invoke (this :f_logUtil) :jm_putF "Found a Windows OS" this ((this :f_commonStrings) :f_GET_INSTANCE))))
                    (set (this :f_genericOperatingSystem) (JR/invoke (WindowsOperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance)))
                    (if (>= (JR/indexOf _osName (_operatingSystems :f_SOLARIS)) 0)
                    (do
                    (if (JR/invoke (LogConfigTypes/jstatic_LOGGING) :jm_contains ((LogConfigTypeFactory/jm_getInstance) :f_FACTORYERROR))
                        (do
                        (JR/invoke (this :f_logUtil) :jm_putF "Found a Solaris OS" this ((this :f_commonStrings) :f_GET_INSTANCE))))
                    (set (this :f_genericOperatingSystem) (JR/invoke (SolarisOperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance)))
                    (do
                    (error (JR/newException "Exception" (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "OS Not Supported: ") :jm_append _osName) :jm_toString)))))))
                (var _log (LogFactory/jm_getInstanceF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "OperatingSystem Info: ") :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (this :f_genericOperatingSystem))) :jm_toString) this ((this :f_commonStrings) :f_GET_INSTANCE)))
                (print (JR/invoke _log :jm_toString))
                (JR/invoke (this :f_logUtil) :jm_putL _log)))
            (return jreturn (this :f_genericOperatingSystem)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (if (JR/invoke (LogConfigTypes/jstatic_LOGGING) :jm_contains ((LogConfigTypeFactory/jm_getInstance) :f_FACTORYERROR))
                (do
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_GET_INSTANCE) _e)))
            (return jreturn (NoOperatingSystem/jstatic_NO_OPERATING_SYSTEM))))))))

(set jproto @{:java-type "OperatingSystemFactory" :java-interfaces [] :jm_getOperatingSystemInstance jm_getOperatingSystemInstance :jm_getOperatingSystemInstance_0 jm_getOperatingSystemInstance})


