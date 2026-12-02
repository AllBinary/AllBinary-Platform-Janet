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
# package org.allbinary.media.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameFeatureImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/GameFeatureImageCacheFactory" "jm_getInstance" args))

# Java class ImageCreationUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createImageWH nil)
(var jm_createImage nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ImageCreationUtil" :jname "org.allbinary.media.image.ImageCreationUtil"} jproto))
    this))
    
(set jm_createImageWH (fn jm_createImageWH [this _width _height]
        (var _image (JR/invoke (GameFeatureImageCacheFactory/jm_getInstance) :jm_get (JR/invoke (JR/classOf this) :jm_getName) _width _height))
        _image))
    
(set jm_createImage (fn jm_createImage [this _width _height _maxScaleX _maxScaleY]
        (var _image (JR/invoke (GameFeatureImageCacheFactory/jm_getInstance) :jm_get (JR/invoke (JR/classOf this) :jm_getName) (JR/i32 (+ (JR/d2i (* _width _maxScaleX)) 1)) (JR/i32 (+ (JR/d2i (* _height _maxScaleY)) 1))))
        _image))

(set jproto @{:java-type "ImageCreationUtil" :java-interfaces [] :jm_createImageWH jm_createImageWH :jm_createImageWH_2 jm_createImageWH :jm_createImage jm_createImage :jm_createImage_4 jm_createImage})


