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
(import ./OpenGLESImageTranslate :as OpenGLESImageTranslate)

# Java class OpenGLESDeviceImageTranslate
(var jproto nil)
(var jnew_0 nil)
(var jm_translate nil)
(var jm_translate2 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLESDeviceImageTranslate" :jname "org.allbinary.image.opengles.OpenGLESDeviceImageTranslate" :f_translateX 0.0 :f_translateY 0.0 :f_translateX2 0.0 :f_translateY2 0.0} jproto))
    (JR/initReceiver this OpenGLESImageTranslate/jproto OpenGLESImageTranslate/jnew_0)
    (put this :f_translateX 0.0)
    (put this :f_translateY 0.0)
    (put this :f_translateX2 0.0)
    (put this :f_translateY2 0.0)
    this))

    
(set jm_translate (fn jm_translate [this _gl _openGLESImage _x _y]
        (JR/invoke (_openGLESImage :f_imageProcessor) :jm_translate _gl (+ (this :f_translateX) (* ((_openGLESImage :f_openGLESImageProperties) :f_scaleX) _x)) (+ (this :f_translateY) (* ((_openGLESImage :f_openGLESImageProperties) :f_scaleY) _y)))))
    
(set jm_translate2 (fn jm_translate2 [this _gl _openGLESImage]
        (JR/invoke (_openGLESImage :f_imageProcessor) :jm_translate _gl (this :f_translateX2) (this :f_translateY2))))

(set jproto (table/setproto @{:java-type "OpenGLESDeviceImageTranslate" :java-interfaces [] :jm_translate jm_translate :types_jm_translate_4 ["Any" "GL10" "OpenGLESImage" "FLOAT" "FLOAT" ]  :jm_translate_4 jm_translate :jm_translate2 jm_translate2 :types_jm_translate2_2 ["Any" "GL10" "OpenGLESImage" ]  :jm_translate2_2 jm_translate2} OpenGLESImageTranslate/jproto))


