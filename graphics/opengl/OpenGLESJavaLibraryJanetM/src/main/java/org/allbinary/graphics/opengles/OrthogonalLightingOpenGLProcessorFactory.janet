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
# package org.allbinary.graphics.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullOpenGLProcessorFactory/jm_getInstance [& args] (JR/call jfile "./NullOpenGLProcessorFactory" "jm_getInstance" args))

# Java class OrthogonalLightingOpenGLProcessorFactory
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
    (var this (JR/constructorTable @{:jclass "OrthogonalLightingOpenGLProcessorFactory" :jname "org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory" :f_sceneLightingOrthogonalModeOpenGLProcessor nil :f_sceneLightsOrthogonalModeOpenGLProcessor nil} jproto))
    (put this :f_sceneLightingOrthogonalModeOpenGLProcessor (NullOpenGLProcessorFactory/jm_getInstance))
    (put this :f_sceneLightsOrthogonalModeOpenGLProcessor (NullOpenGLProcessorFactory/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))

(set jproto @{:java-type "OrthogonalLightingOpenGLProcessorFactory" :java-interfaces [] })


