# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

# Java class OpenGLESImageDraw
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_drawRegion nil)
(var jm_draw nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLESImageDraw" :jname "org.allbinary.image.opengles.OpenGLESImageDraw"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_drawRegion (fn jm_drawRegion [this _gl _viewHeight _x_src _y_src _width _height _x _y _z]
    nil))
    
(set jm_draw (fn jm_draw [this _gl _x _y _z]
    nil))

(set jproto @{:java-type "OpenGLESImageDraw" :java-interfaces [] :jm_drawRegion jm_drawRegion :types_jm_drawRegion_9 ["Any" "GL10" "INT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "INT" "INT" "INT" ]  :jm_drawRegion_9 jm_drawRegion :jm_draw jm_draw :types_jm_draw_4 ["Any" "GL10" "INT" "INT" "INT" ]  :jm_draw_4 jm_draw})


