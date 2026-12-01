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
(defn- SWT/jstatic_NONE [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_NONE" args))
(defn- SWT/jstatic_ON [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_ON" args))
(defn- SWT/jstatic_HIGH [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_HIGH" args))
(defn- Canvas/jnew_2 [& args] (JR/call jfile "../../../../org/eclipse/swt/widgets/Canvas" "jnew_2" args))
(defn- GC/jnew_1 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/GC" "jnew_1" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- PaintListener/jnew_0 [& args] (JR/call jfile "../../../../org/eclipse/swt/events/PaintListener" "jnew_0" args))
(defn- Transform/jnew_1 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/Transform" "jnew_1" args))
(defn- BareMain/jstatic_shell [& args] (JR/call jfile "../../../../org/microemu/app/BareMain" "jstatic_shell" args))
(defn- Image/jnew_3 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/Image" "jnew_3" args))
(defn- SWT/jstatic_NONE [& args] (JR/call jfile "./SWT" "jstatic_NONE" args))
(defn- SWT/jstatic_ON [& args] (JR/call jfile "./SWT" "jstatic_ON" args))
(defn- SWT/jstatic_HIGH [& args] (JR/call jfile "./SWT" "jstatic_HIGH" args))

# Java class ImageUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_create nil)
(var jm_createBufferedImage nil)
(var jm_createBufferedImage2 nil)
(var jm_createBufferedImage3 nil)
(var jm_createBufferedImage4 nil)
(var jm_createBufferedImage5 nil)
(var jm_createBufferedImage6 nil)
(var jm_drawTransformedImage nil)
(var jm_toString_1 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "ImageUtil" :f_logUtil nil :f_commonStrings nil :f_commonSeps nil :f_IIOIMAGE_POOL_NAME nil :f_CREATE_BUFFERED_IMAGE nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_IIOIMAGE_POOL_NAME "IIOIMAGE_POOL_NAME")
    (put this :f_CREATE_BUFFERED_IMAGE "createBufferedImage")
        (try
            (do
            (:jm_putF (this :f_logUtil) ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            ([_e] (do
            (:jm_put (this :f_logUtil) ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))
    
(set jm_create (fn jm_create [this _width _height]
    (label jreturn
        (var _display (JR/className (BareMain/jstatic_shell)))
        (return jreturn (Image/jnew_3 _display _width _height)))))
    
(set jm_createBufferedImage (fn jm_createBufferedImage [this _bufferedImageArray _percent _scale]
    (label jreturn
        (var _size (length _bufferedImageArray))
        (var _scaledBufferedImageArray (array/new-filled _size nil))
        (var _bufferedImage nil)
        (var _imageData nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _bufferedImage (_bufferedImageArray _index))
            (set _imageData (:jm_getImageData _bufferedImage))
            (var _newWidth (JR/idiv (JR/i32 (* (_imageData :f_width) _percent)) 100))
            (var _newHeight (JR/idiv (JR/i32 (* (_imageData :f_height) _percent)) 100))
            (set (_scaledBufferedImageArray _index) (:jm_createBufferedImage5 this _bufferedImage _newWidth _newHeight _scale)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _scaledBufferedImageArray))))
    
(set jm_createBufferedImage2 (fn jm_createBufferedImage2 [this _bufferedImageArray _percent _scale]
    (label jreturn
        (var _size (length _bufferedImageArray))
        (var _scaledBufferedImageArray (array/new-filled _size nil))
        (var _bufferedImage nil)
        (var _imageData nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _bufferedImage (_bufferedImageArray _index))
            (set _imageData (:jm_getImageData _bufferedImage))
            (var _newWidth (* (_imageData :f_width) _percent))
            (var _newHeight (* (_imageData :f_height) _percent))
            (set (_scaledBufferedImageArray _index) (:jm_createBufferedImage5 this _bufferedImage _newWidth _newHeight _scale)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _scaledBufferedImageArray))))
    
(set jm_createBufferedImage3 (fn jm_createBufferedImage3 [this _bufferedImageArray _width _height _scale]
    (label jreturn
        (var _size (length _bufferedImageArray))
        (var _scaledBufferedImageArray (array/new-filled _size nil))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set (_scaledBufferedImageArray _index) (:jm_createBufferedImage5 this (_bufferedImageArray _index) _width _height _scale)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _scaledBufferedImageArray))))
    
(set jm_createBufferedImage4 (fn jm_createBufferedImage4 [this _bufferedImage _newWidth _newHeight]
    (label jreturn
        (return jreturn (:jm_createBufferedImage5 this _bufferedImage _newWidth _newHeight true)))))
    
(set jm_createBufferedImage5 (fn jm_createBufferedImage5 [this _bufferedImage _newWidth _newHeight _scale]
    (label jreturn
        (return jreturn (:jm_createBufferedImage6 this _bufferedImage _newWidth _newHeight _scale false)))))
    
(set jm_createBufferedImage6 (fn jm_createBufferedImage6 [this _bufferedImage _newWidth _newHeight _scale _allowTranslate]
    (label jreturn
        (var _imageData (:jm_getImageData _bufferedImage))
        (var _width (_imageData :f_width))
        (var _height (_imageData :f_height))
        (var _d_newWidth _newWidth)
        (var _d_newHeight _newHeight)
        (var _widthRatio (/ _d_newWidth _width))
        (var _heightRatio (/ _d_newHeight _height))
        (var _ratioX 1.0)
        (var _ratioY 1.0)
        (if _scale
            (do
            (set _ratioX _widthRatio)
            (set _ratioY _heightRatio)))
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendfloat (:jm_append (:jm_appendfloat (:jm_append (:jm_appendint (:jm_append (:jm_appendint (:jm_append (:jm_appendfloat (:jm_append (:jm_appendfloat (StringMaker/jnew_0) _width) ((this :f_commonSeps) :f_FORWARD_SLASH)) _height) ((this :f_commonSeps) :f_COLON)) _newWidth) ((this :f_commonSeps) :f_FORWARD_SLASH)) _newHeight) ((this :f_commonSeps) :f_COLON)) _widthRatio) ((this :f_commonSeps) :f_FORWARD_SLASH)) _heightRatio)) this (this :f_CREATE_BUFFERED_IMAGE))
        (var _dx 0)
        (var _dy 0)
        (if (and (not _scale) _allowTranslate)
            (do
            (set _dx (/ (- _newWidth _width) 2))
            (set _dy (/ (- _newHeight _height) 2))
            (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendfloat (:jm_append (:jm_appendfloat (:jm_append (StringMaker/jnew_0) "Translate dx: ") _dx) " dy: ") _dy)) this (this :f_CREATE_BUFFERED_IMAGE))))
        (var _newBufferedImage (Image/jnew_3 (JR/className (BareMain/jstatic_shell)) _newWidth _newHeight))
        (var _gc (GC/jnew_1 _newBufferedImage))
        (var _affineTransform (Transform/jnew_1 (:jm_getDevice _gc)))
        (:jm_scale _affineTransform _ratioX _ratioY)
        (:jm_translate _affineTransform _dx _dy)
        (:jm_setTransform _gc _affineTransform)
        (:jm_setAntialias _gc (SWT/jstatic_ON))
        (:jm_setInterpolation _gc (SWT/jstatic_HIGH))
        (:jm_drawImage _gc _bufferedImage 0 0 ((:jm_getBounds _bufferedImage) :f_width) ((:jm_getBounds _bufferedImage) :f_height) 0 0 _newWidth _newHeight)
        (:jm_dispose _gc)
        (return jreturn _newBufferedImage))))
    
(set jm_drawTransformedImage (fn jm_drawTransformedImage [this _image _parent _dx _dy _width _height]
    (label jreturn
        (var _imageCanvas (Canvas/jnew_2 _parent (SWT/jstatic_NONE)))
        (:jm_addPaintListener _imageCanvas (PaintListener/jnew_0))
        (return jreturn _imageCanvas))))
    
(set jm_toString_1 (fn jm_toString_1 [this _bufferedImage]
    (label jreturn
        (var _commonLabels (CommonLabels/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (var _imageData (:jm_getImageData _bufferedImage))
        (:jm_append _stringBuffer " org.eclipse.swt.graphics.Image: ")
        (:jm_append _stringBuffer (_commonLabels :f_WIDTH_LABEL))
        (:jm_appendint _stringBuffer (_imageData :f_width))
        (:jm_append _stringBuffer (_commonLabels :f_HEIGHT_LABEL))
        (:jm_appendint _stringBuffer (_imageData :f_height))
        (:jm_append _stringBuffer " Type: ")
        (:jm_appendint _stringBuffer (_imageData :f_type))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto @{:jm_create jm_create :jm_createBufferedImage jm_createBufferedImage :jm_createBufferedImage2 jm_createBufferedImage2 :jm_createBufferedImage3 jm_createBufferedImage3 :jm_createBufferedImage4 jm_createBufferedImage4 :jm_createBufferedImage5 jm_createBufferedImage5 :jm_createBufferedImage6 jm_createBufferedImage6 :jm_drawTransformedImage jm_drawTransformedImage :jm_toString_1 jm_toString_1})


