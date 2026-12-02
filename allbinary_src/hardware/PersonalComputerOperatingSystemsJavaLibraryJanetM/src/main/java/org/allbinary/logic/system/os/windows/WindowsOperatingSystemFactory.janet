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
# package org.allbinary.logic.system.os.windows

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- LogConfigTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory" "jm_getInstance" args))
(defn- LogConfigTypes/jstatic_LOGGING [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes" "jstatic_LOGGING" args))
(defn- NoOperatingSystem/jstatic_NO_OPERATING_SYSTEM [& args] (JR/call jfile "../../../../../../org/allbinary/logic/system/os/NoOperatingSystem" "jstatic_NO_OPERATING_SYSTEM" args))
(defn- OperatingSystems/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/system/os/OperatingSystems" "jm_getInstance" args))
(defn- SystemProperties/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/system/os/SystemProperties" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- WindowsOS/jnew_0 [& args] (JR/call jfile "./WindowsOS" "jnew_0" args))

# Java class WindowsOperatingSystemFactory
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
    (var this (JR/constructorTable @{:jclass "WindowsOperatingSystemFactory" :jname "org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))
    
(set jm_getOperatingSystemInstance (fn jm_getOperatingSystemInstance [this]
    (label jreturn
        (try
            (do
            (var _operatingSystems (OperatingSystems/jm_getInstance))
            (var _osName (JR/invoke (SystemProperties/jm_getInstance) :jm_getName))
            (var _operatingSystemInterface nil)
            (if (= (JR/compareTo _osName (_operatingSystems :f_WINDOWS_NT)) 0)
                (do
                (set _operatingSystemInterface (WindowsOS/jnew_0)))
                (if (= (JR/compareTo _osName (_operatingSystems :f_WINDOWS_10)) 0)
                (do
                (set _operatingSystemInterface (WindowsOS/jnew_0)))
                (if (= (JR/compareTo _osName (_operatingSystems :f_WINDOWS_11)) 0)
                (do
                (set _operatingSystemInterface (WindowsOS/jnew_0)))
                (if (= (JR/compareTo _osName (_operatingSystems :f_WINDOWS2000)) 0)
                (do
                (set _operatingSystemInterface (WindowsOS/jnew_0)))
                (if (= (JR/compareTo _osName (_operatingSystems :f_WINDOWS_XP)) 0)
                (do
                (set _operatingSystemInterface (WindowsOS/jnew_0)))
                (if (= (JR/compareTo _osName (_operatingSystems :f_WINDOWS_VISTA)) 0)
                (do
                (set _operatingSystemInterface (WindowsOS/jnew_0)))
                (do
                (if (JR/invoke _operatingSystems :jm_isUnknownSpecificOSAllowed)
                    (do
                    (set _operatingSystemInterface (WindowsOS/jnew_0)))
                    (do
                    (error (JR/newException "Exception" (string "Specific Windows OS Not Supported: " _osName))))))))))))
            (return jreturn _operatingSystemInterface))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (if (JR/invoke (LogConfigTypes/jstatic_LOGGING) :jm_contains ((LogConfigTypeFactory/jm_getInstance) :f_FACTORYERROR))
                (do
                (var _commonStrings (CommonStrings/jm_getInstance))
                (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_GET_INSTANCE) _e)))
            (return jreturn (NoOperatingSystem/jstatic_NO_OPERATING_SYSTEM))))))))

(set jproto @{:java-type "WindowsOperatingSystemFactory" :java-interfaces [] :jm_getOperatingSystemInstance jm_getOperatingSystemInstance :jm_getOperatingSystemInstance_0 jm_getOperatingSystemInstance})


