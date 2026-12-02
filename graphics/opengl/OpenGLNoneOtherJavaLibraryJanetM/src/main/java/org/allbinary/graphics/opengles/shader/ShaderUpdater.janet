# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.opengles.shader

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- RendererStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/renderer/RendererStrings" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class ShaderUpdater
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_onSurfaceCreated nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ShaderUpdater" :jname "org.allbinary.graphics.opengles.shader.ShaderUpdater" :f_commonStrings nil :f_rendererStrings nil} jproto))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_rendererStrings (RendererStrings/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_onSurfaceCreated (fn jm_onSurfaceCreated [this _gl _eglConfig]
    nil))

(set jproto @{:java-type "ShaderUpdater" :java-interfaces [] :jm_onSurfaceCreated jm_onSurfaceCreated :types_jm_onSurfaceCreated_2 ["Any" "GL10" "EGLConfig" ]  :jm_onSurfaceCreated_2 jm_onSurfaceCreated})


