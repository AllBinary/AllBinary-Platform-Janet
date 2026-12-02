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
# package org.allbinary.data.resource

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/InputStream :as InputStream)
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Thread :as Thread)
(import ../../../../java/lang/ClassLoader :as ClassLoader)

#J2SE - J2ME
# Java class ResourceUtil
(var jproto nil)
(var jcell_classLoader :jnone)
(var jstatic_classLoader nil)
(var jsetstatic_classLoader nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_setLoadingPaths nil)
(var jm_setClassLoader nil)
(var jm_getResourceAsStream nil)
(var jm_getResourceAsStreamAtStart nil)
(var jm_addResource nil)

(set jstatic_classLoader (fn jstatic_classLoader []
  (when (= jcell_classLoader :jnone) (set jcell_classLoader ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_classLoader))
(set jsetstatic_classLoader (fn jsetstatic_classLoader [value] (set jcell_classLoader value)))

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ResourceUtil" :jname "org.allbinary.data.resource.ResourceUtil" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))
    
(set jm_setLoadingPaths (fn jm_setLoadingPaths [this _path _ext]
        (JR/invoke (this :f_logUtil) :jm_putF ((CommonStrings/jm_getInstance) :f_NOT_IMPLEMENTED) this "setLoadingPaths")))
    
(set jm_setClassLoader (fn jm_setClassLoader [this _classLoader]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Resource Loader: ") :jm_append (JR/invoke (JR/classOf _classLoader) :jm_getName)) :jm_toString) this "setClassLoader")
        (set jcell_classLoader _classLoader)))
    
(set jm_getResourceAsStream (fn jm_getResourceAsStream [this _resource]
        (var _inputStream (JR/invoke this :jm_getResourceAsStreamAtStart _resource 2))
        (if (nil? _inputStream)
            (do
            (set _inputStream (JR/invoke this :jm_getResourceAsStreamAtStart _resource 1))
            (if (nil? _inputStream)
                (do
                (error (JR/newException "Exception" (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Unable to obtain: ") :jm_append _resource) :jm_toString)))))))
        _inputStream))
    
(set jm_getResourceAsStreamAtStart (fn jm_getResourceAsStreamAtStart [this _resource _startIndex]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _index (JR/indexOf _resource (_commonSeps :f_COLON)))
        (var _resourcePath (JR/substring _resource (JR/i32 (+ _index _startIndex))))
        (var _inputStream (JR/invoke (JR/classOf _resource) :jm_getResourceAsStream _resourcePath))
        (if (not (nil? _inputStream))
            (do
            (break _inputStream)))
        (var _classLoader (jstatic_classLoader))
        (set _inputStream (JR/invoke _classLoader :jm_getResourceAsStream _resourcePath))
        (if (not (nil? _inputStream))
            (do
            (break _inputStream)))
        (set _inputStream (JR/invoke (JR/invoke (Thread/jm_currentThread) :jm_getContextClassLoader) :jm_getResourceAsStream _resourcePath))
        (if (not (nil? _inputStream))
            (do
            (break _inputStream)))
        (break _inputStream)))
    
(set jm_addResource (fn jm_addResource [this _resource _value]
    nil))

(set jproto @{:java-type "ResourceUtil" :java-interfaces [] :jm_setLoadingPaths jm_setLoadingPaths :types_jm_setLoadingPaths_2 ["Any" "String" "String" ]  :jm_setLoadingPaths_2 jm_setLoadingPaths :jm_setClassLoader jm_setClassLoader :types_jm_setClassLoader_1 ["Any" "ClassLoader" ]  :jm_setClassLoader_1 jm_setClassLoader :jm_getResourceAsStream jm_getResourceAsStream :types_jm_getResourceAsStream_1 ["Any" "String" ]  :jm_getResourceAsStream_1 jm_getResourceAsStream :jm_getResourceAsStreamAtStart jm_getResourceAsStreamAtStart :types_jm_getResourceAsStreamAtStart_2 ["Any" "String" "INT" ]  :jm_getResourceAsStreamAtStart_2 jm_getResourceAsStreamAtStart :jm_addResource jm_addResource :types_jm_addResource_2 ["Any" "String" "Integer" ]  :jm_addResource_2 jm_addResource})


