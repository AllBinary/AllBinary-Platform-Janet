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
(defn- NullOpenGLProcessorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/NullOpenGLProcessorFactory" "jm_getInstance" args))
(defn- OpenGLCapabilities/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLCapabilities" "jm_getInstance" args))
(import ./ShaderComposite :as ShaderComposite)
(defn- Shader/jnew_0 [& args] (JR/call jfile "./Shader" "jnew_0" args))
(defn- CompositeShaderUpdater/jm_getInstance [& args] (JR/call jfile "./CompositeShaderUpdater" "jm_getInstance" args))
(defn- ShaderInitializer/jm_getInstance [& args] (JR/call jfile "./ShaderInitializer" "jm_getInstance" args))
(defn- ModelViewProjection/jm_getInstance [& args] (JR/call jfile "./ModelViewProjection" "jm_getInstance" args))

# Java class NullShaderComposite
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_8 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (let [janonymousThis (jnew_8 ((OpenGLCapabilities/jm_getInstance) :f_VERSION_2_0) @[(Shader/jnew_0) (Shader/jnew_0)] (CompositeShaderUpdater/jm_getInstance) (ShaderInitializer/jm_getInstance) (ModelViewProjection/jm_getInstance) (NullOpenGLProcessorFactory/jm_getInstance) (NullOpenGLProcessorFactory/jm_getInstance) (NullOpenGLProcessorFactory/jm_getInstance))] (put janonymousThis :jm_init_1 (fn [janonymousThis _gl]
    nil)) (put janonymousThis :jm_init (get janonymousThis :jm_init_1)) janonymousThis)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_8 (fn jnew_8 [_requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor]
    (var this (JR/constructorTable @{:jclass "NullShaderComposite" :jname "org.allbinary.graphics.opengles.shader.NullShaderComposite"} jproto))
        (JR/initReceiver this ShaderComposite/jproto ShaderComposite/jnew_8 _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor)
        (set (this :f_useProgramShaderOpenGLProcessor) (NullOpenGLProcessorFactory/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "NullShaderComposite" :java-interfaces [] } ShaderComposite/jproto))


