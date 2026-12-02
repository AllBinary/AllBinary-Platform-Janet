# Generated Code Do Not Modify
# package org.platform

(import ../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../java/io/InputStream :as InputStream)

# Java class OpenGLResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_isExcluded nil)
(var jm_getIdentifier nil)
(var jm_openRawResource nil)
(var jm_openRawResourceFromName nil)
(var jm_getResourceAsStream nil)
(var jm_getPackageName nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLResources" :jname "org.platform.OpenGLResources"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_init (fn jm_init [this]
    nil))
    
(set jm_isExcluded (fn jm_isExcluded [this _name]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getIdentifier (fn jm_getIdentifier [this _name _defType _defPackage]
        (error (JR/newException "RuntimeException"))))
    
(set jm_openRawResource (fn jm_openRawResource [this _id]
        (error (JR/newException "RuntimeException"))))
    
(set jm_openRawResourceFromName (fn jm_openRawResourceFromName [this _resourceName]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getResourceAsStream (fn jm_getResourceAsStream [this _resourceName]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getPackageName (fn jm_getPackageName [this]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:java-type "OpenGLResources" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_isExcluded jm_isExcluded :types_jm_isExcluded_1 ["Any" "String" ]  :jm_isExcluded_1 jm_isExcluded :jm_getIdentifier jm_getIdentifier :types_jm_getIdentifier_3 ["Any" "String" "String" "String" ]  :jm_getIdentifier_3 jm_getIdentifier :jm_openRawResource jm_openRawResource :jm_openRawResource_1 jm_openRawResource :jm_openRawResourceFromName jm_openRawResourceFromName :types_jm_openRawResourceFromName_1 ["Any" "String" ]  :jm_openRawResourceFromName_1 jm_openRawResourceFromName :jm_getResourceAsStream jm_getResourceAsStream :types_jm_getResourceAsStream_1 ["Any" "String" ]  :jm_getResourceAsStream_1 jm_getResourceAsStream :jm_getPackageName jm_getPackageName :jm_getPackageName_0 jm_getPackageName})


