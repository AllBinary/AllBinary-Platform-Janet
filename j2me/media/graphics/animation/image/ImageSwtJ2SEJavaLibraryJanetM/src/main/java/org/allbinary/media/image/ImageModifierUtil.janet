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
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- ModifierOpenGLESImageProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/ModifierOpenGLESImageProcessor" "jm_getInstance" args))
(defn- OpenGLESImage/jstatic_TYPE [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLESImage" "jstatic_TYPE" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- PreLogUtil/jm_putOE [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_putOE" args))
(defn- ImageCopyUtil/jm_getInstance [& args] (JR/call jfile "./ImageCopyUtil" "jm_getInstance" args))
(defn- SwtOpenGLESImageBridge/jm_getOpenGLESImage [& args] (JR/call jfile "./SwtOpenGLESImageBridge" "jm_getOpenGLESImage" args))

# Java class ImageModifierUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_setBasicColorP nil)
(var jm_setColor nil)
(var jm_changeColor nil)
(var jm_setAlpha nil)
(var jm_setAlphaSWT nil)
(var jm_getImageArray nil)
(var jm_handleImage nil)
(var jm_reset nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "ImageModifierUtil" :f_logUtil nil :f_imageCopyUtil nil :f_features nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_imageCopyUtil (ImageCopyUtil/jm_getInstance))
    (put this :f_features (Features/jm_getInstance))
    this))

    
(set jm_getInstanceOrCreate (fn jm_getInstanceOrCreate []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
    nil))
    
(set jm_setColor (fn jm_setColor [this _unusedOriginalImage _image _imageIndex _basicColor]
        (var _newBufferedImage nil)
        (if (:jm_isMutable _image)
            (do
            (var _swtImage _image)
            (set _newBufferedImage (:jm_getImage _swtImage)))
            (do
            (var _swtImage _image)
            (set _newBufferedImage (:jm_getImage _swtImage))))
        (var _r (_basicColor :f_red))
        (var _g (_basicColor :f_green))
        (var _b (_basicColor :f_blue))
        (var _width (:jm_getWidth _image))
        (var _height (:jm_getHeight _image))
        (var _imageData (:jm_getImageData _newBufferedImage))
        (if (= (_imageData :f_depth) 24)
            (do
            (var _rx 0)
            (var _gx 0)
            (var _bx 0)
            (var _index3 0)
            (do
                (var _index 0)
                (while (< _index _width)
                    (do
                (do
                    (var _index2 0)
                    (while (< _index2 _height)
                        (do
                    (set _index3 (JR/i32 (+ (JR/i32 (* _index2 (_imageData :f_bytesPerLine))) (JR/i32 (* _index 4)))))
                    (set _rx (JR/i32 (blshift (band ((_imageData :f_data) _index3) 0xFF) 16)))
                    (set _gx (JR/i32 (blshift (band ((_imageData :f_data) (JR/i32 (+ _index3 1))) 0xFF) 8)))
                    (set _bx (band ((_imageData :f_data) (JR/i32 (+ _index3 2))) 0xFF))
                    (if (or (or (not= _rx 0) (not= _gx 0)) (not= _bx 0))
                        (do
                        (set ((_imageData :f_data) _index3) (JR/i8 _r))
                        (set ((_imageData :f_data) (JR/i32 (+ _index3 1))) (JR/i8 _g))
                        (set ((_imageData :f_data) (JR/i32 (+ _index3 2))) (JR/i8 _b)))))
                        (do (set _index2 (JR/i32 (+ _index2 1)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))))))
    
(set jm_changeColor (fn jm_changeColor [this _unusedOriginalImage _image _imageIndex _basicColor]
    (label jreturn
        (if (:jm_isFeature (this :f_features) ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (if (>= (:jm_getType _image) (OpenGLESImage/jstatic_TYPE))
                (do
                (var _openGLESImage (SwtOpenGLESImageBridge/jm_getOpenGLESImage _image))
                (set (_openGLESImage :f_imageProcessor) (ModifierOpenGLESImageProcessor/jm_getInstance))
                (set ((_openGLESImage :f_openGLESImageProperties) :f_redf) (:jm_getRedComponent _basicColor))
                (set ((_openGLESImage :f_openGLESImageProperties) :f_greenf) (:jm_getGreenComponent _basicColor))
                (set ((_openGLESImage :f_openGLESImageProperties) :f_bluef) (:jm_getBlueComponent _basicColor))
                (return jreturn)))))
        (var _newBufferedImage nil)
        (if (:jm_isMutable _image)
            (do
            (var _swtImage _image)
            (set _newBufferedImage (:jm_getImage _swtImage)))
            (do
            (var _swtImage _image)
            (set _newBufferedImage (:jm_getImage _swtImage))))
        (var _MAX 255)
        (var _r (/ (_basicColor :f_red) _MAX))
        (var _g (/ (_basicColor :f_green) _MAX))
        (var _b (/ (_basicColor :f_blue) _MAX))
        (var _rx 0)
        (var _gx 0)
        (var _bx 0)
        (var _imageData (:jm_getImageData _newBufferedImage))
        (if (= (_imageData :f_depth) 24)
            (do
            (var _size (length (_imageData :f_data)))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _rx (JR/i32 (blshift (band ((_imageData :f_data) _index) 0xFF) 16)))
                (set _gx (JR/i32 (blshift (band ((_imageData :f_data) (JR/i32 (+ _index 1))) 0xFF) 8)))
                (set _bx (band ((_imageData :f_data) (JR/i32 (+ _index 2))) 0xFF))
                (set _rx (JR/d2i (* _rx _r)))
                (set _gx (JR/d2i (* _gx _g)))
                (set _bx (JR/d2i (* _bx _b)))
                (set ((_imageData :f_data) _index) (JR/i8 _rx))
                (set ((_imageData :f_data) (JR/i32 (+ _index 1))) (JR/i8 _gx))
                (set ((_imageData :f_data) (JR/i32 (+ _index 2))) (JR/i8 _bx)))
                    (do (set _index (JR/i32 (+ _index 4)))))))))))
    
(set jm_setAlpha (fn jm_setAlpha [this _unusedOriginalImage _image _imageIndex _alphaInt]
    (label jreturn
        (if (:jm_isFeature (this :f_features) ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (if (>= (:jm_getType _image) (OpenGLESImage/jstatic_TYPE))
                (do
                (var _openGLESImage (SwtOpenGLESImageBridge/jm_getOpenGLESImage _image))
                (set (_openGLESImage :f_imageProcessor) (ModifierOpenGLESImageProcessor/jm_getInstance))
                (set ((_openGLESImage :f_openGLESImageProperties) :f_alphaf) (/ _alphaInt 255))
                (return jreturn)))))
        (:jm_setAlphaSWT this _image _alphaInt))))
    
(set jm_setAlphaSWT (fn jm_setAlphaSWT [this _image _alphaInt]
        (var _alpha (JR/i8 _alphaInt))
        (var _newBufferedImage nil)
        (if (:jm_isMutable _image)
            (do
            (var _swtImage _image)
            (set _newBufferedImage (:jm_getImage _swtImage)))
            (do
            (var _swtImage _image)
            (set _newBufferedImage (:jm_getImage _swtImage))))
        (set ((:jm_getImageData _newBufferedImage) :f_alpha) _alpha)))
    
(set jm_getImageArray (fn jm_getImageArray [this _originalImageArray]
    (label jreturn
        (try
            (do
            (var _newImageArray (array/new-filled (length _originalImageArray) nil))
            (var _size (length _newImageArray))
            (var _originalImage nil)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _originalImage (_originalImageArray _index))
                (var _image (:jm_createImage (this :f_imageCopyUtil) _originalImage))
                (set (_newImageArray _index) _image))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn _newImageArray))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (PreLogUtil/jm_putOE (_commonStrings :f_EXCEPTION) this "getImageArray" _e)
            (return jreturn _originalImageArray)))))))
    
(set jm_handleImage (fn jm_handleImage [this _imageArray _index _image]
    nil))
    
(set jm_reset (fn jm_reset [this]
    nil))

(set jproto @{:jm_setBasicColorP jm_setBasicColorP :jm_setColor jm_setColor :jm_changeColor jm_changeColor :jm_setAlpha jm_setAlpha :jm_setAlphaSWT jm_setAlphaSWT :jm_getImageArray jm_getImageArray :jm_handleImage jm_handleImage :jm_reset jm_reset})


