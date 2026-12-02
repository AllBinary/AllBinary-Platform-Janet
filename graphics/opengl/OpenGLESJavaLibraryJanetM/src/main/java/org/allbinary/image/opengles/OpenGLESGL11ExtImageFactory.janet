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
    (var this (JR/constructorTable @{:jclass "OpenGLESGL11ExtImageFactory" :jname "org.allbinary.image.opengles.OpenGLESGL11ExtImageFactory"} jproto))
    (JR/initReceiver this OpenGLImageFactory/jproto OpenGLImageFactory/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance [this _image _bitmapFactory _textureFactory]
        (OpenGLESGL11ExtImage/jnew_3 _image _bitmapFactory _textureFactory)))

(set jproto (table/setproto @{:java-type "OpenGLESGL11ExtImageFactory" :java-interfaces [] :jm_getInstance jm_getInstance :types_jm_getInstance_3 ["Any" "Image" "PlatformBitmapBaseFactory" "PlatformTextureBaseFactory" ]  :jm_getInstance_3 jm_getInstance} OpenGLImageFactory/jproto))


