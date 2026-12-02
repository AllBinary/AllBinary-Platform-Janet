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

# Java class ShaderStrings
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
    (var this (JR/constructorTable @{:jclass "ShaderStrings" :jname "org.allbinary.graphics.opengles.shader.ShaderStrings" :f_NO_PROGRAM_HANDLE nil :f_UNIFORM_BLOCK_HANDLE nil :f_UNIFORM_HANDLE nil :f_UNIFORM_ATTRIBUTE_HANDLE nil} jproto))
    (put this :f_NO_PROGRAM_HANDLE "No program handle")
    (put this :f_UNIFORM_BLOCK_HANDLE "Uniform Block Handle: ")
    (put this :f_UNIFORM_HANDLE "Uniform Handle: ")
    (put this :f_UNIFORM_ATTRIBUTE_HANDLE "Uniform Attribute Handle: ")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))

(set jproto @{:java-type "ShaderStrings" :java-interfaces [] })


