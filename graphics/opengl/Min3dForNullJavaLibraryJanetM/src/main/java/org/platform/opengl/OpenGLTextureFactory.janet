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
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "OpenGLTextureFactory" :f_gluUtils nil} jproto))
    (put this :f_gluUtils (OpenGLGLUUtils/jm_getInstance))
    (JR/superInit this (PlatformTextureBaseFactory/jnew_0))
    this))
    
(set jm_load (fn jm_load [this _gl _target _level _image _border _flip]
        (error (JR/newException "RuntimeException"))))

(set jproto (table/setproto @{:jm_load jm_load} PlatformTextureBaseFactory/jproto))


