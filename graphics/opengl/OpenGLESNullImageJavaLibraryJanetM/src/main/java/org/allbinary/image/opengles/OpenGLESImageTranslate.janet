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
# package org.allbinary.image.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class OpenGLESImageTranslate
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_translate nil)
(var jm_translate2 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLESImageTranslate" :jname "org.allbinary.image.opengles.OpenGLESImageTranslate"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_translate (fn jm_translate [this _gl _openGLESImage _x _y]
        (JR/invoke (_openGLESImage :f_imageProcessor) :jm_translate _gl _x _y)))
    
(set jm_translate2 (fn jm_translate2 [this _gl _openGLESImage]
    nil))

(set jproto @{:java-type "OpenGLESImageTranslate" :java-interfaces [] :jm_translate jm_translate :types_jm_translate_4 ["Any" "GL10" "OpenGLESImage" "FLOAT" "FLOAT" ]  :jm_translate_4 jm_translate :jm_translate2 jm_translate2 :types_jm_translate2_2 ["Any" "GL10" "OpenGLESImage" ]  :jm_translate2_2 jm_translate2})


