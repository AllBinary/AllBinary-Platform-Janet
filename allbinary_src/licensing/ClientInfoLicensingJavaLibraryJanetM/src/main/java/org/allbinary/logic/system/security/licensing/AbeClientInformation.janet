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
# package org.allbinary.logic.system.security.licensing

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LicenseInitInfoUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/business/init/LicenseInitInfoUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringValidationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringValidationUtil" "jm_getInstance" args))
(defn- OperatingSystemFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/system/os/OperatingSystemFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ./ClientInformation :as ClientInformation)

# This is the information sent to the license server
# Java class AbeClientInformation
(var jproto nil)
(var jnew_4 nil)
(var jm_init nil)

    
(set jnew_4 (fn jnew_4 [_name _version _specialName _shortName]
    (var this (JR/constructorTable @{:jclass "AbeClientInformation" :jname "org.allbinary.logic.system.security.licensing.AbeClientInformation" :f_logUtil nil} jproto))
        (JR/initReceiver this ClientInformation/jproto ClientInformation/jnew_4 _name _version _specialName _shortName)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))
    
(set jm_init (fn jm_init [this]
        (try
            (do
            (JR/invoke this :jm_setOperatingSystemInterface (JR/invoke (OperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance))
            (var _licenseInitInfo (JR/invoke (LicenseInitInfoUtil/jm_getInstance) :jm_read))
            (JR/invoke this :jm_setLicenseId (JR/invoke _licenseInitInfo :jm_getLicenseId))
            (JR/invoke this :jm_setLicenseServers (JR/invoke _licenseInitInfo :jm_getServerList))
            (var _stringValidationUtil (StringValidationUtil/jm_getInstance))
            (if (JR/invoke _stringValidationUtil :jm_isEmpty (JR/invoke this :jm_getLicenseId))
                (do
                (var _NONE "No License Id")
                (JR/invoke this :jm_setLicenseId _NONE)))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Special Name: ") :jm_append (JR/invoke this :jm_getSpecialName)) :jm_toString) this (_commonStrings :f_CONSTRUCTOR)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _logUtil (LogUtil/jm_getInstance))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke _logUtil :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR) _e))))))

(set jproto (table/setproto @{:java-type "AbeClientInformation" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init} ClientInformation/jproto))


