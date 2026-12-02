# Generated Code Do Not Modify
# package org.platform.graphics

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../org/allbinary/image/opengles/OpenGLImageUtilBase :as OpenGLImageUtilBase)

# Java class OpenGLImageUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLImageUtil" :jname "org.platform.graphics.OpenGLImageUtil"} jproto))
    (JR/initReceiver this OpenGLImageUtilBase/jproto OpenGLImageUtilBase/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))

(set jproto (table/setproto @{:java-type "OpenGLImageUtil" :java-interfaces [] } OpenGLImageUtilBase/jproto))


