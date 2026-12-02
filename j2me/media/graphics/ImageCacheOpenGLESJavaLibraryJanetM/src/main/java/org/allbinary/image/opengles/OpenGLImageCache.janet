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
(import ../../../../java/io/InputStream :as InputStream)
(defn- NullImage/jstatic_NULL_IMAGE [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE" args))
(defn- NullGL10/jstatic_NULL_GL10 [& args] (JR/call jfile "../../../../org/allbinary/device/NullGL10" "jstatic_NULL_GL10" args))
(defn- AllBinaryRendererBase3/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/renderer/AllBinaryRendererBase3" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../org/allbinary/image/ImageCache :as ImageCache)
(defn- ImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- PreResourceImageUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/PreResourceImageUtil" "jm_getInstance" args))
(defn- SynchObject/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/thread/SynchObject" "jnew_0" args))
(defn- OpenGLESImage/jstatic_NULL_OPENGL_IMAGE [& args] (JR/call jfile "./OpenGLESImage" "jstatic_NULL_OPENGL_IMAGE" args))

#ImageCacheOpenGLESJavaLibrary
# Java class OpenGLImageCache
(var jproto nil)
(var jnew_0 nil)
(var jm_addListener nil)
(var jm_update nil)
(var jm_createImage nil)
(var jm_createImageFromInputStream nil)
(var jm_getGlP nil)
(var jm_init nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLImageCache" :jname "org.allbinary.image.opengles.OpenGLImageCache" :f_imageCache nil :f_preResourceImageUtil nil :f_gl nil :f_lock nil :f_list nil :f_renderer nil} jproto))
    (JR/initReceiver this ImageCache/jproto ImageCache/jnew_0)
    (put this :f_imageCache (ImageCacheFactory/jm_getInstance))
    (put this :f_preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
    (put this :f_gl (NullGL10/jstatic_NULL_GL10))
    (put this :f_lock (SynchObject/jnew_0))
    (put this :f_list (BasicArrayListD/jnew_0))
    (put this :f_renderer (AllBinaryRendererBase3/jnew_0))
    this))
    
(set jm_addListener (fn jm_addListener [this _renderer]
        (set (this :f_renderer) _renderer)))
    
(set jm_update (fn jm_update [this _gl]
        (set (this :f_gl) _gl)
        (do
            (do
                (var _index (JR/i32 (- (JR/invoke (this :f_list) :jm_size) 1)))
                (while (>= _index 0)
                    (do
                (var _openGLESImage (((this :f_list) :f_objectArray) _index))
                (if (not= _openGLESImage (OpenGLESImage/jstatic_NULL_OPENGL_IMAGE))
                    (do
                    (JR/invoke _openGLESImage :jm_set _gl))))
                    (do (set _index (JR/i32 (- _index 1)))))))))
    
(set jm_createImage (fn jm_createImage [this _caller _width _height]
    (var _width _width)
    (var _height _height)
        (var _textureSize _width)
        (if (> _height _width)
            (do
            (set _textureSize _height)))
        (do
            (while (not= (% _textureSize 4) 0)
                (do
            (set _textureSize (JR/i32 (+ _textureSize 1))))))
        (set _width _textureSize)
        (set _height _textureSize)
        (var _image2 (JR/invoke (this :f_imageCache) :jm_get _caller _width _height))
        (var _image (JR/invoke (this :f_preResourceImageUtil) :jm_encapsulate _image2))
        (do
            (if (not= _image (NullImage/jstatic_NULL_IMAGE))
                (do
                (JR/invoke (this :f_list) :jm_add _image))))
        _image))
    
(set jm_createImageFromInputStream (fn jm_createImageFromInputStream [this _key _inputStream]
        (var _cachedImage (JR/invoke (this :f_imageCache) :jm_getWithKey _key))
        (var _image (JR/invoke (this :f_preResourceImageUtil) :jm_encapsulate _cachedImage))
        (do
            (if (not= _image (NullImage/jstatic_NULL_IMAGE))
                (do
                (JR/invoke (this :f_list) :jm_add _image))))
        _image))
    
(set jm_getGlP (fn jm_getGlP [this]
        (this :f_gl)))
    
(set jm_init (fn jm_init [this _image]
        (try
            (do
            (do
                (if (JR/invoke (this :f_list) :jm_contains _image)
                    (do
                    (error (JR/newException "RuntimeException"))))
                (JR/invoke (this :f_list) :jm_add _image))
            (JR/invoke (this :f_renderer) :jm_add _image))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_INIT) _e))))))

(set jproto (table/setproto @{:java-type "OpenGLImageCache" :java-interfaces [] :jm_addListener jm_addListener :types_jm_addListener_1 ["Any" "Any" ]  :jm_addListener_1 jm_addListener :jm_update jm_update :types_jm_update_1 ["Any" "GL10" ]  :jm_update_1 jm_update :jm_createImage jm_createImage :types_jm_createImage_3 ["Any" "String" "INT" "INT" ]  :jm_createImage_3 jm_createImage :jm_createImageFromInputStream jm_createImageFromInputStream :types_jm_createImageFromInputStream_2 ["Any" "Any" "InputStream" ]  :jm_createImageFromInputStream_2 jm_createImageFromInputStream :jm_getGlP jm_getGlP :jm_getGlP_0 jm_getGlP :jm_init jm_init :types_jm_init_1 ["Any" "Image" ]  :jm_init_1 jm_init} ImageCache/jproto))


