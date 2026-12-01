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
# package org.allbinary.media.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ImageCopyUtil/jm_getInstance [& args] (JR/call jfile "./ImageCopyUtil" "jm_getInstance" args))

# Java class ImageJ2MEScaleUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_scaleArray nil)
(var jm_scale nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "ImageJ2MEScaleUtil"} jproto))
    this))
    
(set jm_scaleArray (fn jm_scaleArray [this _images _width _height]
    (label jreturn
        (var _scaledImages (array/new-filled (length _images) nil))
        (do
            (var _index (length _images))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set (_scaledImages _index) (:jm_scale this (_images _index) _width _height)))))
        (return jreturn _scaledImages))))
    
(set jm_scale (fn jm_scale [this _image _width _height]
    (label jreturn
        (var _scaledImage (:jm_createImageWH (ImageCopyUtil/jm_getInstance) _image _width _height true))
        (return jreturn _scaledImage))))

(set jproto @{:jm_scaleArray jm_scaleArray :jm_scale jm_scale})


