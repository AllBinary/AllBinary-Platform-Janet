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
(defn- ImageCopyUtil/jm_getInstance [& args] (JR/call jfile "./ImageCopyUtil" "jm_getInstance" args))

# Java class ImageScaleUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createImage2 nil)
(var jm_createImage3 nil)
(var jm_scale2 nil)
(var jm_scale nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ImageScaleUtil" :jname "org.allbinary.media.image.ImageScaleUtil" :f_logUtil nil :f_commonStrings nil :f_imageCopyUtil nil :f_gameFeatureFactory nil :f_features nil :f_NO_COPY nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_imageCopyUtil (ImageCopyUtil/jm_getInstance))
    (put this :f_gameFeatureFactory (GameFeatureFactory/jm_getInstance))
    (put this :f_features (Features/jm_getInstance))
    (put this :f_NO_COPY "SWT should not copy images after initial loading as the alpha is not honored")
    this))
    
(set jm_createImage2 (fn jm_createImage2 [this _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached]
        (JR/invoke this :jm_createImage3 _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached true)))
    
(set jm_createImage3 (fn jm_createImage3 [this _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached _mutable]
        (if (not (JR/invoke (this :f_features) :jm_isFeature ((this :f_gameFeatureFactory) :f_POST_IMAGE_LOADING_MODIFICATION)))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (this :f_NO_COPY) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (break _originalImage)))
        (var _width (JR/invoke _originalImage :jm_getWidth))
        (var _height (JR/invoke _originalImage :jm_getHeight))
        (var _scaleX (/ _scaleNominatorX _scaleDenominatorX))
        (var _scaleY (/ _scaleNominatorY _scaleDenominatorY))
        (var _scaledImage (JR/invoke (this :f_imageCopyUtil) :jm_createImageWH _originalImage (JR/d2i (* _scaleX _width)) (JR/d2i (* _scaleY _height)) _mutable))
        (break _scaledImage)))
    
(set jm_scale2 (fn jm_scale2 [this _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY]
        (JR/invoke this :jm_scale _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY true)))
    
(set jm_scale (fn jm_scale [this _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY _mutable]
        (var _width (JR/invoke _originalImage :jm_getWidth))
        (var _height (JR/invoke _originalImage :jm_getHeight))
        (var _scaledImage (JR/invoke (this :f_imageCopyUtil) :jm_createImageWH _originalImage (JR/d2i (* _scaleX _width)) (JR/d2i (* _scaleY _height)) _mutable))
        (set (_originalImageArray 0) _scaledImage)))

(set jproto @{:java-type "ImageScaleUtil" :java-interfaces [] :jm_createImage2 jm_createImage2 :types_jm_createImage2_7 ["Any" "ImageCache" "Image" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "BOOLEAN" ]  :jm_createImage2_7 jm_createImage2 :jm_createImage3 jm_createImage3 :types_jm_createImage3_8 ["Any" "ImageCache" "Image" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "BOOLEAN" "BOOLEAN" ]  :jm_createImage3_8 jm_createImage3 :jm_scale2 jm_scale2 :types_jm_scale2_8 ["Any" "Image" "[Image" "[Image" "INT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" ]  :jm_scale2_8 jm_scale2 :jm_scale jm_scale :types_jm_scale_9 ["Any" "Image" "[Image" "[Image" "INT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "BOOLEAN" ]  :jm_scale_9 jm_scale})


