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

# Java class PaintableToImageUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getImage nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PaintableToImageUtil" :jname "org.allbinary.image.PaintableToImageUtil"} jproto))
    this))

    
(set jm_getImage (fn jm_getImage [_paintableInterface _width _height]
        (var _image (JR/invoke (GameFeatureImageCacheFactory/jm_getInstance) :jm_get (JR/invoke (JR/classOf (jstatic_instance)) :jm_getName) _width _height))
        (var _graphics (JR/invoke _image :jm_getGraphics))
        (JR/invoke _paintableInterface :jm_paint _graphics)
        _image))

(set jproto @{:java-type "PaintableToImageUtil" :java-interfaces [] })


