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
(import ./OpenGLObject3dProcessor :as OpenGLObject3dProcessor)

# Java class UniformCameraPositionOpenGLProcessor
(var jproto nil)
(var jnew_2 nil)
(var jm_process nil)

    
(set jnew_2 (fn jnew_2 [_shaderComposite _handleIndex]
    (var this (JR/constructorTable @{:jclass "UniformCameraPositionOpenGLProcessor" :jname "org.allbinary.graphics.opengles.shader.UniformCameraPositionOpenGLProcessor"} jproto))
    (JR/initReceiver this OpenGLObject3dProcessor/jproto OpenGLObject3dProcessor/jnew_0)
    this))
    
(set jm_process (fn jm_process [this _gl _anyType]
    nil))

(set jproto (table/setproto @{:java-type "UniformCameraPositionOpenGLProcessor" :java-interfaces [] :jm_process jm_process :types_jm_process_2 ["Any" "GL10" "Any" ]  :jm_process_2 jm_process} OpenGLObject3dProcessor/jproto))


