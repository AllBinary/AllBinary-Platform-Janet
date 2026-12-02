# Generated Code Do Not Modify
# package org.platform.opengl

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../org/allbinary/platform/opengles/PlatformTextureBaseFactory :as PlatformTextureBaseFactory)
(defn- OpenGLGLUUtils/jm_getInstance [& args] (JR/call jfile "./OpenGLGLUUtils" "jm_getInstance" args))

# Java class OpenGLTextureFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_load nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLTextureFactory" :jname "org.platform.opengl.OpenGLTextureFactory" :f_gluUtils nil} jproto))
    (JR/initReceiver this PlatformTextureBaseFactory/jproto PlatformTextureBaseFactory/jnew_0)
    (put this :f_gluUtils (OpenGLGLUUtils/jm_getInstance))
    this))
    
(set jm_load (fn jm_load [this _gl _target _level _image _border _flip]
        (error (JR/newException "RuntimeException"))))

(set jproto (table/setproto @{:java-type "OpenGLTextureFactory" :java-interfaces [] :jm_load jm_load :types_jm_load_6 ["Any" "GL10" "INT" "INT" "Image" "INT" "BOOLEAN" ]  :jm_load_6 jm_load} PlatformTextureBaseFactory/jproto))


