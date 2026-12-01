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
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- OpenGLESImage/jstatic_TYPE [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLESImage" "jstatic_TYPE" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- ImageSwtRotationUtil/jm_getInstance [& args] (JR/call jfile "./ImageSwtRotationUtil" "jm_getInstance" args))
(defn- SwtOpenGLESImageBridge/jm_getOpenGLESImage [& args] (JR/call jfile "./SwtOpenGLESImageBridge" "jm_getOpenGLESImage" args))

# Java class ImageRotationUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_rotateImage nil)
(var jm_createRotatedImage nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "ImageRotationUtil" :f_imageSwtRotationUtil nil :f_features nil} jproto))
    (put this :f_imageSwtRotationUtil (ImageSwtRotationUtil/jm_getInstance))
    (put this :f_features (Features/jm_getInstance))
    this))
    
(set jm_rotateImage (fn jm_rotateImage [this _originalImage _image _totalAngle]
    (label jreturn
        (var _originalImage2 _originalImage)
        (if (:jm_isFeature (this :f_features) ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
            (do
            (if (>= (:jm_getType _image) (OpenGLESImage/jstatic_TYPE))
                (do
                (var _openGLESImage (SwtOpenGLESImageBridge/jm_getOpenGLESImage _image))
                (set ((_openGLESImage :f_openGLESImageProperties) :f_angle) _totalAngle)
                (return jreturn))
                (do
                (PreLogUtil/jm_put (string (string (string "OpenGL but image is: " (JR/str _image)) " type: ") (JR/str (:jm_getType _image))) this "rotateImage")))))
        (var _originalSwtImage (:jm_getImage _originalImage2))
        (var _gc nil)
        (var _copySwtImage nil)
        (if (:jm_isMutable _image)
            (do
            (var _swtImage _image)
            (set _copySwtImage (:jm_getImage _swtImage))
            (set _gc (:jm_getGc _swtImage))
            (:jm_rotateImage (this :f_imageSwtRotationUtil) _originalSwtImage _copySwtImage _gc _totalAngle))
            (do
            (PreLogUtil/jm_put (string "No rotation for: " (:jm_toString _image)) this "rotateImage"))))))
    
(set jm_createRotatedImage (fn jm_createRotatedImage [this _originalImage _rotationInDegrees]
    (label jreturn
        (return jreturn _originalImage))))

(set jproto @{:jm_rotateImage jm_rotateImage :jm_createRotatedImage jm_createRotatedImage})


