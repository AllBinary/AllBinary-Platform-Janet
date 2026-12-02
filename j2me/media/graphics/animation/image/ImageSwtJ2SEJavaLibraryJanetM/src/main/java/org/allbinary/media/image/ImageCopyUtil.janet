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
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- OpenGLUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLUtil" "jm_getInstance" args))
(defn- OpenGLESDeviceImageTranslate/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLESDeviceImageTranslate" "jnew_0" args))
(defn- OpenGLESImage/jstatic_TYPE [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLESImage" "jstatic_TYPE" args))
(defn- OpenGLESImageExclusionUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLESImageExclusionUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- SwtDeviceComponent/jm_createImage [& args] (JR/call jfile "../../../../org/microemu/app/ui/swt/SwtDeviceComponent" "jm_createImage" args))
(defn- PostLoadSwtImmutableImageProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/microemu/device/swt/PostLoadSwtImmutableImageProcessor" "jnew_1" args))
(defn- PostLoadSwtMutableImageProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/microemu/device/swt/PostLoadSwtMutableImageProcessor" "jnew_1" args))
(defn- SwtImmutableImage/jnew_2 [& args] (JR/call jfile "../../../../org/microemu/device/swt/SwtImmutableImage" "jnew_2" args))
(defn- SwtMutableImage/jnew_2 [& args] (JR/call jfile "../../../../org/microemu/device/swt/SwtMutableImage" "jnew_2" args))
(defn- SwtMutableImage/jnew_1 [& args] (JR/call jfile "../../../../org/microemu/device/swt/SwtMutableImage" "jnew_1" args))
(defn- SwtOpenGLESImageBridge/jm_isCustomScaling [& args] (JR/call jfile "./SwtOpenGLESImageBridge" "jm_isCustomScaling" args))
(defn- SwtOpenGLESImageBridge/jm_getBitmapImage [& args] (JR/call jfile "./SwtOpenGLESImageBridge" "jm_getBitmapImage" args))
(defn- SwtOpenGLESImageBridge/jm_addImage [& args] (JR/call jfile "./SwtOpenGLESImageBridge" "jm_addImage" args))
(defn- SwtOpenGLESImageBridge/jm_getOpenGLESImage [& args] (JR/call jfile "./SwtOpenGLESImageBridge" "jm_getOpenGLESImage" args))
(defn- SwtOpenGLESImageBridge/jm_asImage [& args] (JR/call jfile "./SwtOpenGLESImageBridge" "jm_asImage" args))

# Java class ImageCopyUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createImageForRotation nil)
(var jm_createImage nil)
(var jm_createImageWH nil)
(var jm_createImage2 nil)
(var jm_createImageScale nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ImageCopyUtil" :jname "org.allbinary.media.image.ImageCopyUtil" :f_logUtil nil :f_commonStrings nil :f_gameFeatureFactory nil :f_features nil :f_openGLFeatureFactory nil :f_openGLUtil nil :f_openGLESImageExclusionUtil nil :f_NO_COPY nil :f_UNABLE nil :f_INFORMATION nil :f_LEADERBOARD nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_gameFeatureFactory (GameFeatureFactory/jm_getInstance))
    (put this :f_features (Features/jm_getInstance))
    (put this :f_openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
    (put this :f_openGLUtil (OpenGLUtil/jm_getInstance))
    (put this :f_openGLESImageExclusionUtil (OpenGLESImageExclusionUtil/jm_getInstance))
    (put this :f_NO_COPY "SWT should not copy images after initial loading as the alpha is not honored")
    (put this :f_UNABLE "Unable to scale image without dimensions")
    (put this :f_INFORMATION "about_")
    (put this :f_LEADERBOARD "leaderboard")
    this))
    
(set jm_createImageForRotation (fn jm_createImageForRotation [this _originalImage]
        (if (JR/invoke (this :f_features) :jm_isFeature ((this :f_openGLFeatureFactory) :f_OPENGL))
            (do
            (var _image _originalImage)
            (set _image (SwtOpenGLESImageBridge/jm_addImage (this :f_openGLUtil) _image))
            (break _image))
            (do
            (break (JR/invoke this :jm_createImage _originalImage))))))
    
(set jm_createImage (fn jm_createImage [this _originalImage]
        (if (not (JR/invoke (this :f_features) :jm_isFeature ((this :f_gameFeatureFactory) :f_POST_IMAGE_LOADING_MODIFICATION)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (this :f_NO_COPY) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (break _originalImage)))
        (var _originalImage2 _originalImage)
        (if (JR/invoke (this :f_features) :jm_isFeature ((this :f_openGLFeatureFactory) :f_OPENGL))
            (do
            (if (>= (JR/invoke _originalImage :jm_getType) (OpenGLESImage/jstatic_TYPE))
                (do
                (var _openGLESImage (SwtOpenGLESImageBridge/jm_getOpenGLESImage _originalImage))
                (set _originalImage2 (SwtOpenGLESImageBridge/jm_getBitmapImage _openGLESImage))))))
        (var _image nil)
        (if (JR/invoke _originalImage2 :jm_isMutable)
            (do
            (var _originalMutableImage _originalImage2)
            (set _image (SwtMutableImage/jnew_1 (SwtDeviceComponent/jm_createImage (JR/invoke (_originalMutableImage :f_image) :jm_getImageData)))))
            (do
            (var _originalImmutableImage _originalImage2)
            (set _image (SwtMutableImage/jnew_1 (SwtDeviceComponent/jm_createImage (JR/invoke (_originalImmutableImage :f_image) :jm_getImageData))))))
        (set _image (SwtOpenGLESImageBridge/jm_addImage (this :f_openGLUtil) _image))
        (break _image)))
    
(set jm_createImageWH (fn jm_createImageWH [this _originalImage _width _height _mutable]
        (var _originalImage2 _originalImage)
        (if (not (JR/invoke (this :f_features) :jm_isFeature ((this :f_gameFeatureFactory) :f_POST_IMAGE_LOADING_MODIFICATION)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (this :f_NO_COPY) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (break _originalImage)))
        (if (JR/invoke (this :f_features) :jm_isFeature ((this :f_openGLFeatureFactory) :f_OPENGL))
            (do
            (if (SwtOpenGLESImageBridge/jm_isCustomScaling (this :f_openGLESImageExclusionUtil) _originalImage)
                (do
                (break (JR/invoke this :jm_createImage2 _originalImage _width _height _mutable))))
            (if (>= (JR/invoke _originalImage :jm_getType) (OpenGLESImage/jstatic_TYPE))
                (do
                (var _openGLESImage (SwtOpenGLESImageBridge/jm_getOpenGLESImage _originalImage))
                (set _originalImage2 (SwtOpenGLESImageBridge/jm_getBitmapImage _openGLESImage))))))
        (var _image nil)
        (if (and (JR/invoke _originalImage2 :jm_isMutable) _mutable)
            (do
            (var _originalMutableImage _originalImage2)
            (if (not (nil? (JR/invoke _originalMutableImage :jm_getImage)))
                (do
                (var _imageData2 (JR/invoke (_originalMutableImage :f_image) :jm_getImageData))
                (var _imageData (JR/invoke _imageData2 :jm_scaledTo _width _height))
                (set _image (SwtMutableImage/jnew_1 (SwtDeviceComponent/jm_createImage _imageData))))
                (do
                (set _image (SwtMutableImage/jnew_2 (JR/invoke _originalMutableImage :jm_getName) (PostLoadSwtMutableImageProcessor/jnew_1 _originalMutableImage))))))
            (do
            (var _originalImmutableImage _originalImage2)
            (if (not (nil? (JR/invoke _originalImmutableImage :jm_getImage)))
                (do
                (var _imageData2 (JR/invoke (_originalImmutableImage :f_image) :jm_getImageData))
                (if (and (> _width 0) (> _height 0))
                    (do
                    (var _imageData (JR/invoke _imageData2 :jm_scaledTo _width _height))
                    (set _image (SwtImmutableImage/jnew_2 (JR/invoke _originalImage :jm_getName) (SwtDeviceComponent/jm_createImage _imageData))))
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF (this :f_UNABLE) this ((this :f_commonStrings) :f_CONSTRUCTOR))
                    (set _image (SwtImmutableImage/jnew_2 (JR/invoke _originalImmutableImage :jm_getName) (PostLoadSwtImmutableImageProcessor/jnew_1 _originalImmutableImage))))))
                (do
                (set _image (SwtImmutableImage/jnew_2 (JR/invoke _originalImmutableImage :jm_getName) (PostLoadSwtImmutableImageProcessor/jnew_1 _originalImmutableImage)))))))
        (set _image (SwtOpenGLESImageBridge/jm_addImage (this :f_openGLUtil) _image))
        (break _image)))
    
(set jm_createImage2 (fn jm_createImage2 [this _originalImage _width _height _mutable]
        (var _originalImage2 _originalImage)
        (if (not (JR/invoke (this :f_features) :jm_isFeature ((this :f_gameFeatureFactory) :f_POST_IMAGE_LOADING_MODIFICATION)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (this :f_NO_COPY) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (break _originalImage)))
        (var _image nil)
        (if (JR/invoke (this :f_features) :jm_isFeature ((this :f_openGLFeatureFactory) :f_OPENGL))
            (do
            (var _displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
            (if (>= (JR/invoke _originalImage :jm_getType) (OpenGLESImage/jstatic_TYPE))
                (do
                (var _openGLESImage (SwtOpenGLESImageBridge/jm_getOpenGLESImage _originalImage))
                (var _openGLESImageProperties (_openGLESImage :f_openGLESImageProperties))
                (var _openGLWidth (JR/invoke (_openGLESImage :f_openGLBitmap) :jm_getWidth))
                (var _openGLHeight (JR/invoke (_openGLESImage :f_openGLBitmap) :jm_getHeight))
                (set (_openGLESImageProperties :f_scaleX2) (/ _width _openGLWidth))
                (set (_openGLESImageProperties :f_scaleX) (_openGLESImageProperties :f_scaleX2))
                (set (_openGLESImageProperties :f_scaleY2) (/ _height _openGLHeight))
                (set (_openGLESImageProperties :f_scaleY) (_openGLESImageProperties :f_scaleY2))
                (set (_openGLESImageProperties :f_scaleX) (* (_openGLESImageProperties :f_scaleX) 0.75))
                (set (_openGLESImageProperties :f_scaleY) (* (_openGLESImageProperties :f_scaleY) 0.75))
                (if (not= (% (JR/invoke _originalImage :jm_getHeight) 2) 0)
                    (do
                    (set (_openGLESImageProperties :f_scaleX2) (+ (_openGLESImageProperties :f_scaleX2) (/ 1.0 _openGLWidth)))
                    (set (_openGLESImageProperties :f_scaleY2) (+ (_openGLESImageProperties :f_scaleY2) (/ 1.0 _openGLHeight)))))
                (set _image (SwtOpenGLESImageBridge/jm_asImage _openGLESImage)))
                (do
                (set _image _originalImage)
                (var _openGLESImage (SwtOpenGLESImageBridge/jm_getOpenGLESImage (SwtOpenGLESImageBridge/jm_addImage (this :f_openGLUtil) _image)))
                (var _openGLESImageProperties (_openGLESImage :f_openGLESImageProperties))
                (set (_openGLESImageProperties :f_scaleX2) (/ _width (JR/invoke _openGLESImage :jm_getWidth)))
                (set (_openGLESImageProperties :f_scaleX) (_openGLESImageProperties :f_scaleX2))
                (set (_openGLESImageProperties :f_scaleY2) (/ _height (JR/invoke _openGLESImage :jm_getHeight)))
                (set (_openGLESImageProperties :f_scaleY) (_openGLESImageProperties :f_scaleY2))
                (if (JR/invoke (JR/invoke _image :jm_getName) :jm_startsWith (this :f_INFORMATION))
                    (do
                    (set (_openGLESImage :f_openGLESImageTranslate) (OpenGLESDeviceImageTranslate/jnew_0))
                    (var _openGLESDeviceImageTranslate (_openGLESImage :f_openGLESImageTranslate))
                    (set (_openGLESDeviceImageTranslate :f_translateX) (/ (/ (JR/invoke _displayInfoSingleton :jm_getLastWidth) 1.4) (_openGLESImageProperties :f_scaleX)))
                    (set (_openGLESDeviceImageTranslate :f_translateY) (/ (JR/idiv (JR/invoke _displayInfoSingleton :jm_getLastHeight) 4) (_openGLESImageProperties :f_scaleY)))
                    (set (_openGLESImageProperties :f_scaleX) (* (_openGLESImageProperties :f_scaleX) 0.25))
                    (set (_openGLESImageProperties :f_scaleY) (* (_openGLESImageProperties :f_scaleY) 0.25)))
                    (do
                    (set (_openGLESImageProperties :f_scaleX) (* (_openGLESImageProperties :f_scaleX) 0.75))
                    (set (_openGLESImageProperties :f_scaleY) (* (_openGLESImageProperties :f_scaleY) 0.75))
                    (if (JR/invoke (JR/invoke _image :jm_getName) :jm_startsWith (this :f_LEADERBOARD))
                        (do
                        (set (_openGLESImage :f_openGLESImageTranslate) (OpenGLESDeviceImageTranslate/jnew_0))
                        (var _openGLESDeviceImageTranslate (_openGLESImage :f_openGLESImageTranslate))
                        (set (_openGLESDeviceImageTranslate :f_translateX) (/ (JR/idiv (JR/i32 (- (JR/invoke _displayInfoSingleton :jm_getLastWidth))) 40) (_openGLESImageProperties :f_scaleX)))))
                    (if (JR/invoke (JR/invoke _image :jm_getName) :jm_startsWith (this :f_LEADERBOARD))
                        (do
                        nil)
                        (do
                        (set (_openGLESImageProperties :f_scaleX) 1.0)
                        (set (_openGLESImageProperties :f_scaleY) 1.0)))))
                (set _image (SwtOpenGLESImageBridge/jm_asImage _openGLESImage)))))
            (do
            (if (and (JR/invoke _originalImage2 :jm_isMutable) _mutable)
                (do
                (var _originalMutableImage _originalImage2)
                (if (not (nil? (JR/invoke _originalMutableImage :jm_getImage)))
                    (do
                    (var _imageData2 (JR/invoke (_originalMutableImage :f_image) :jm_getImageData))
                    (var _imageData (JR/invoke _imageData2 :jm_scaledTo _width _height))
                    (set _image (SwtMutableImage/jnew_1 (SwtDeviceComponent/jm_createImage _imageData))))
                    (do
                    (set _image (SwtMutableImage/jnew_2 (JR/invoke _originalMutableImage :jm_getName) (PostLoadSwtMutableImageProcessor/jnew_1 _originalMutableImage))))))
                (do
                (var _originalImmutableImage _originalImage2)
                (if (not (nil? (JR/invoke _originalImmutableImage :jm_getImage)))
                    (do
                    (var _imageData2 (JR/invoke (_originalImmutableImage :f_image) :jm_getImageData))
                    (var _imageData (JR/invoke _imageData2 :jm_scaledTo _width _height))
                    (set _image (SwtImmutableImage/jnew_2 (JR/invoke _originalImage :jm_getName) (SwtDeviceComponent/jm_createImage _imageData))))
                    (do
                    (set _image (SwtImmutableImage/jnew_2 (JR/invoke _originalImmutableImage :jm_getName) (PostLoadSwtImmutableImageProcessor/jnew_1 _originalImmutableImage)))))))
            (set _image (SwtOpenGLESImageBridge/jm_addImage (this :f_openGLUtil) _image))))
        (break _image)))
    
(set jm_createImageScale (fn jm_createImageScale [this _originalImage _canvasScale _resize]
    (label jreturn
        (if (not (JR/invoke (this :f_features) :jm_isFeature ((this :f_gameFeatureFactory) :f_POST_IMAGE_LOADING_MODIFICATION)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (this :f_NO_COPY) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (return jreturn _originalImage)))
        (var _newWidth (JR/d2i (* (JR/invoke _originalImage :jm_getWidth) _canvasScale)))
        (var _newHeight (JR/d2i (* (JR/invoke _originalImage :jm_getHeight) _canvasScale)))
        (if _resize
            (do
            (if (< _newWidth _newHeight)
                (do
                (set _newWidth _newHeight)))
            (if (< _newHeight _newWidth)
                (do
                (set _newHeight _newWidth)))))
        (var _image (JR/invoke this :jm_createImageWH _originalImage _newWidth _newHeight true))
        (if (JR/invoke _image :jm_isMutable)
            (do
            (var _originalImageData (JR/invoke (JR/invoke _originalImage :jm_getImage) :jm_getImageData))
            (var _mutableImage2 _image)
            (var _halfWidthDelta (JR/idiv (JR/i32 (- _newWidth (JR/invoke _originalImage :jm_getWidth))) 2))
            (var _halfHeightDelta (JR/idiv (JR/i32 (- _newHeight (JR/invoke _originalImage :jm_getHeight))) 2))
            (var _originalPixelArray (JR/tagArray "I" (array/new-filled (JR/i32 (* (JR/invoke _originalImage :jm_getWidth) (JR/invoke _originalImage :jm_getHeight))) 0)))
            (var _newPixelArray (JR/tagArray "I" (array/new-filled (JR/i32 (* (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight))) 0)))
            (var _width (JR/invoke _originalImage :jm_getWidth))
            (var _height (JR/invoke _originalImage :jm_getHeight))
            (do
                (var _i 0)
                (while (< _i _height)
                    (do
                (JR/invoke _originalImageData :jm_getPixels 0 _i _width _originalPixelArray (JR/i32 (* _i _width))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (do
                (var _index _halfWidthDelta)
                (while (< _index _width)
                    (do
                (do
                    (var _index2 _halfHeightDelta)
                    (while (< _index2 _height)
                        (do
                    (set (_newPixelArray (JR/i32 (+ _index (JR/i32 (* _index2 _width))))) (_originalPixelArray (JR/i32 (+ (JR/i32 (- _index _halfWidthDelta)) (JR/i32 (* (JR/i32 (- _index2 _halfHeightDelta)) _width)))))))
                        (do (set _index2 (JR/i32 (+ _index2 1)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke (JR/invoke (JR/invoke _mutableImage2 :jm_getImage) :jm_getImageData) :jm_setPixels 0 0 (JR/invoke _image :jm_getWidth) _newPixelArray 0)
            (return jreturn _image))
            (do
            (var _originalImmutableImage _image)
            (var _originalImageData (JR/invoke (JR/invoke _originalImage :jm_getImage) :jm_getImageData))
            (var _halfWidthDelta (JR/idiv (JR/i32 (- _newWidth (JR/invoke _originalImage :jm_getWidth))) 2))
            (var _halfHeightDelta (JR/idiv (JR/i32 (- _newHeight (JR/invoke _originalImage :jm_getHeight))) 2))
            (var _originalPixelArray (JR/tagArray "I" (array/new-filled (JR/i32 (* (JR/invoke _originalImage :jm_getWidth) (JR/invoke _originalImage :jm_getHeight))) 0)))
            (var _newPixelArray (JR/tagArray "I" (array/new-filled (JR/i32 (* (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight))) 0)))
            (var _width (JR/invoke _originalImage :jm_getWidth))
            (var _height (JR/invoke _originalImage :jm_getHeight))
            (do
                (var _i 0)
                (while (< _i _height)
                    (do
                (JR/invoke _originalImageData :jm_getPixels 0 _i _width _originalPixelArray (JR/i32 (* _i _width))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (do
                (var _index _halfWidthDelta)
                (while (< _index _width)
                    (do
                (do
                    (var _index2 _halfHeightDelta)
                    (while (< _index2 _height)
                        (do
                    (set (_newPixelArray (JR/i32 (+ _index (JR/i32 (* _index2 _width))))) (_originalPixelArray (JR/i32 (+ (JR/i32 (- _index _halfWidthDelta)) (JR/i32 (* (JR/i32 (- _index2 _halfHeightDelta)) _width)))))))
                        (do (set _index2 (JR/i32 (+ _index2 1)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke (JR/invoke (JR/invoke _originalImmutableImage :jm_getImage) :jm_getImageData) :jm_setPixels 0 0 (JR/invoke _image :jm_getWidth) _newPixelArray 0)
            (return jreturn _image))))))

(set jproto @{:java-type "ImageCopyUtil" :java-interfaces [] :jm_createImageForRotation jm_createImageForRotation :types_jm_createImageForRotation_1 ["Any" "Image" ]  :jm_createImageForRotation_1 jm_createImageForRotation :jm_createImage jm_createImage :types_jm_createImage_1 ["Any" "Image" ]  :jm_createImage_1 jm_createImage :jm_createImageWH jm_createImageWH :types_jm_createImageWH_4 ["Any" "Image" "INT" "INT" "BOOLEAN" ]  :jm_createImageWH_4 jm_createImageWH :jm_createImage2 jm_createImage2 :types_jm_createImage2_4 ["Any" "Image" "INT" "INT" "BOOLEAN" ]  :jm_createImage2_4 jm_createImage2 :jm_createImageScale jm_createImageScale :types_jm_createImageScale_3 ["Any" "Image" "FLOAT" "BOOLEAN" ]  :jm_createImageScale_3 jm_createImageScale})


