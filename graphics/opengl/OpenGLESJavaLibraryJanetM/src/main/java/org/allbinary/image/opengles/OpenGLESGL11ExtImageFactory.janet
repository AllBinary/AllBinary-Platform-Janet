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
# package org.allbinary.image.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./OpenGLImageFactory :as OpenGLImageFactory)
(defn- OpenGLESGL11ExtImage/jnew_3 [& args] (JR/call jfile "./OpenGLESGL11ExtImage" "jnew_3" args))

# Java class OpenGLESGL11ExtImageFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "OpenGLESGL11ExtImageFactory"} jproto))
    (JR/superInit this (OpenGLImageFactory/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _image _bitmapFactory _textureFactory]
    (label jreturn
        (return jreturn (OpenGLESGL11ExtImage/jnew_3 _image _bitmapFactory _textureFactory)))))

(set jproto (table/setproto @{:jm_getInstance jm_getInstance} OpenGLImageFactory/jproto))


