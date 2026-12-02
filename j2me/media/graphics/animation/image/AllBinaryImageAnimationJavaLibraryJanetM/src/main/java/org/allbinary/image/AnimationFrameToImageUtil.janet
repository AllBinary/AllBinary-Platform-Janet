#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.image

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameFeatureImageCacheFactory/jm_getInstance [& args] (JR/call jfile "./GameFeatureImageCacheFactory" "jm_getInstance" args))

# Java class AnimationFrameToImageUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getInstanceTranslate nil)
(var jm_getInstanceWH nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AnimationFrameToImageUtil" :jname "org.allbinary.image.AnimationFrameToImageUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getInstanceTranslate (fn jm_getInstanceTranslate [this _width _height _animationInterface]
        (var _image (JR/invoke (GameFeatureImageCacheFactory/jm_getInstance) :jm_get (JR/invoke (JR/classOf (jstatic_instance)) :jm_getName) (brshift (JR/i32 (* _width 3)) 1) (brshift (JR/i32 (* _height 3)) 1)))
        (var _graphics (JR/invoke _image :jm_getGraphics))
        (var _tranlateX (brshift _width 2))
        (var _tranlateY (brshift _height 2))
        (JR/invoke _graphics :jm_translate _tranlateX _tranlateY)
        (JR/invoke _animationInterface :jm_paintXY _graphics 0 0)
        (JR/invoke _graphics :jm_translate (JR/i32 (- _tranlateX)) (JR/i32 (- _tranlateY)))
        _image))
    
(set jm_getInstanceWH (fn jm_getInstanceWH [this _width _height _animationInterface]
        (var _image (JR/invoke (GameFeatureImageCacheFactory/jm_getInstance) :jm_get (JR/invoke (JR/classOf (jstatic_instance)) :jm_getName) _width _height))
        (var _graphics (JR/invoke _image :jm_getGraphics))
        (JR/invoke _animationInterface :jm_paintXY _graphics 0 0)
        _image))

(set jproto @{:java-type "AnimationFrameToImageUtil" :java-interfaces [] :jm_getInstanceTranslate jm_getInstanceTranslate :types_jm_getInstanceTranslate_3 ["Any" "INT" "INT" "Animation" ]  :jm_getInstanceTranslate_3 jm_getInstanceTranslate :jm_getInstanceWH jm_getInstanceWH :types_jm_getInstanceWH_3 ["Any" "INT" "INT" "Animation" ]  :jm_getInstanceWH_3 jm_getInstanceWH})


