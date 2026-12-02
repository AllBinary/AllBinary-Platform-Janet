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
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- SWT/jstatic_ON [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_ON" args))
(defn- SWT/jstatic_HIGH [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_HIGH" args))
(defn- GC/jnew_1 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/GC" "jnew_1" args))
(defn- ImageUtil/jm_getInstance [& args] (JR/call jfile "./ImageUtil" "jm_getInstance" args))

# Java class ImageSwtRotationUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getRotatedImage nil)
(var jm_getRotatedImage2 nil)
(var jm_rotateImage nil)
(var jm_getRotatedImageSWT nil)
(var jm_getRotatedImages nil)
(var jm_createSpriteImage nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ImageSwtRotationUtil" :jname "org.allbinary.media.image.ImageSwtRotationUtil" :f_logUtil nil :f_commonStrings nil :f_imageUtil nil :f_gameFeatureFactory nil :f_features nil :f_NO_COPY nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_imageUtil (ImageUtil/jm_getInstance))
    (put this :f_gameFeatureFactory (GameFeatureFactory/jm_getInstance))
    (put this :f_features (Features/jm_getInstance))
    (put this :f_NO_COPY "SWT should not copy images after initial loading as the alpha is not honored")
    this))
    
(set jm_getRotatedImage (fn jm_getRotatedImage [this _bufferedImage _totalAngle]
        (if (not (JR/invoke (this :f_features) :jm_isFeature ((this :f_gameFeatureFactory) :f_POST_IMAGE_LOADING_MODIFICATION)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (this :f_NO_COPY) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (break _bufferedImage)))
        (break _bufferedImage)))
    
(set jm_getRotatedImage2 (fn jm_getRotatedImage2 [this _bufferedImage _newBufferedImage _gc _angle]
        (if (not (JR/invoke (this :f_features) :jm_isFeature ((this :f_gameFeatureFactory) :f_POST_IMAGE_LOADING_MODIFICATION)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (this :f_NO_COPY) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (break _bufferedImage)))
        (break _bufferedImage)))
    
(set jm_rotateImage (fn jm_rotateImage [this _originalSwtImage _newSwtImage _gc _totalAngle]
        (JR/invoke this :jm_getRotatedImage2 _originalSwtImage _newSwtImage _gc _totalAngle)))
    
(set jm_getRotatedImageSWT (fn jm_getRotatedImageSWT [this _bufferedImage _newSwtImage _gc _totalAngle]
        (JR/invoke this :jm_getRotatedImage2 _bufferedImage _newSwtImage _gc _totalAngle)))
    
(set jm_getRotatedImages (fn jm_getRotatedImages [this _bufferedImage _numberOfFrames _totalAngle]
        (var _bufferedImageArray (array/new-filled _numberOfFrames nil))
        (var _angle 0)
        (var _size (length _bufferedImageArray))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _angle (JR/i32 (* (JR/idiv _totalAngle _size) _index)))
            (set (_bufferedImageArray _index) (JR/invoke this :jm_getRotatedImage _bufferedImage _angle)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _bufferedImageArray))
    
(set jm_createSpriteImage (fn jm_createSpriteImage [this _bufferedImageArray]
        (var _columns 9)
        (var _rows 0)
        (var _size (length _bufferedImageArray))
        (if (< _size _columns)
            (do
            (set _columns _size)))
        (set _rows (JR/idiv _size _columns))
        (if (not= (% _size _columns) 0)
            (do
            (set _rows (JR/i32 (+ _rows 1)))))
        (var _firstBufferedImage (_bufferedImageArray 0))
        (var _imageData (JR/invoke _firstBufferedImage :jm_getImageData))
        (var _bufferedImage (JR/invoke (this :f_imageUtil) :jm_create (JR/i32 (* (_imageData :f_width) _columns)) (JR/i32 (* (_imageData :f_height) _rows))))
        (var _gc (GC/jnew_1 _bufferedImage))
        (JR/invoke _gc :jm_setAntialias (SWT/jstatic_ON))
        (JR/invoke _gc :jm_setInterpolation (SWT/jstatic_HIGH))
        (var _columnIndex 0)
        (var _rowIndex 0)
        (var _nextBufferedImage nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (if (and (not= (JR/idiv _index 9) 0) (= (% _index 9) 0))
                (do
                (set _rowIndex (JR/i32 (+ _rowIndex 1)))
                (set _columnIndex 0)))
            (set _nextBufferedImage (_bufferedImageArray _index))
            (set _imageData (JR/invoke _nextBufferedImage :jm_getImageData))
            (JR/invoke _gc :jm_drawImage _bufferedImage 0 0 ((JR/invoke _bufferedImage :jm_getBounds) :f_width) ((JR/invoke _bufferedImage :jm_getBounds) :f_height) (JR/i32 (* (_imageData :f_width) _columnIndex)) (JR/i32 (* (_imageData :f_height) _rowIndex)) (_imageData :f_width) (_imageData :f_height))
            (set _columnIndex (JR/i32 (+ _columnIndex 1))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _gc :jm_dispose)
        _bufferedImage))

(set jproto @{:java-type "ImageSwtRotationUtil" :java-interfaces [] :jm_getRotatedImage jm_getRotatedImage :types_jm_getRotatedImage_2 ["Any" "Image" "INT" ]  :jm_getRotatedImage_2 jm_getRotatedImage :jm_getRotatedImage2 jm_getRotatedImage2 :types_jm_getRotatedImage2_4 ["Any" "Image" "Image" "GC" "FLOAT" ]  :jm_getRotatedImage2_4 jm_getRotatedImage2 :jm_rotateImage jm_rotateImage :types_jm_rotateImage_4 ["Any" "Image" "Image" "GC" "INT" ]  :jm_rotateImage_4 jm_rotateImage :jm_getRotatedImageSWT jm_getRotatedImageSWT :types_jm_getRotatedImageSWT_4 ["Any" "Image" "Image" "GC" "INT" ]  :jm_getRotatedImageSWT_4 jm_getRotatedImageSWT :jm_getRotatedImages jm_getRotatedImages :types_jm_getRotatedImages_3 ["Any" "Image" "INT" "INT" ]  :jm_getRotatedImages_3 jm_getRotatedImages :jm_createSpriteImage jm_createSpriteImage :jm_createSpriteImage_1 jm_createSpriteImage})


