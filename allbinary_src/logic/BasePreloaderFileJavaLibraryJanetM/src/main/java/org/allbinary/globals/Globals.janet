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
# package org.allbinary.globals

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringValidationUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringValidationUtil" "jm_getInstance" args))
(defn- WebappClassLoaderInfo/jm_setLoader [& args] (JR/call jfile "../../../org/allbinary/logic/system/loader/WebappClassLoaderInfo" "jm_setLoader" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../java/lang/ClassLoader :as ClassLoader)
(defn- AppUrlGlobals/jnew_0 [& args] (JR/call jfile "./AppUrlGlobals" "jnew_0" args))
(defn- URLGLOBALS/jm_init [& args] (JR/call jfile "./URLGLOBALS" "jm_init" args))
(defn- URLGLOBALS/jm_getWebappPath [& args] (JR/call jfile "./URLGLOBALS" "jm_getWebappPath" args))

# Java class Globals
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Globals" :jname "org.allbinary.globals.Globals" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))
    
(set jm_init (fn jm_init [this _classLoader _pathString]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _appUrlGlobals (AppUrlGlobals/jnew_0))
        (JR/invoke _appUrlGlobals :jm_setWebappPath _pathString)
        (URLGLOBALS/jm_init _appUrlGlobals)
        (WebappClassLoaderInfo/jm_setLoader _classLoader)
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Setting Up AllBinary System Configuration Args: ")
        (JR/invoke _stringBuffer :jm_append _pathString)
        (JR/invoke _stringBuffer :jm_append " ClassLoader: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (JR/classOf _classLoader) :jm_getName))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this (_commonStrings :f_INIT))
        (var _stringValidationUtil (StringValidationUtil/jm_getInstance))
        (if (JR/invoke _stringValidationUtil :jm_isEmpty _pathString)
            (do
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (JR/invoke _stringBuffer :jm_append "No Path Provided. Using Process Path: ")
            (JR/invoke _stringBuffer :jm_append _pathString)
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_EQUALS))
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
            (JR/invoke _stringBuffer :jm_append (URLGLOBALS/jm_getWebappPath))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this (_commonStrings :f_INIT))))
        (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
        (JR/invoke _stringBuffer :jm_append "Webapp Path Set To: ")
        (JR/invoke _stringBuffer :jm_append (URLGLOBALS/jm_getWebappPath))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this (_commonStrings :f_INIT))))

(set jproto @{:java-type "Globals" :java-interfaces [] :jm_init jm_init :types_jm_init_2 ["Any" "ClassLoader" "String" ]  :jm_init_2 jm_init})


