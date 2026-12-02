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
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ImageUtil" :jname "org.allbinary.media.image.ImageUtil" :f_logUtil nil :f_commonStrings nil :f_commonSeps nil :f_IIOIMAGE_POOL_NAME nil :f_CREATE_BUFFERED_IMAGE nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_IIOIMAGE_POOL_NAME "IIOIMAGE_POOL_NAME")
    (put this :f_CREATE_BUFFERED_IMAGE "createBufferedImage")
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))
    
(set jm_create (fn jm_create [this _width _height]
        (var _display (JR/invoke (BareMain/jstatic_shell) :jm_getDisplay))
        (Image/jnew_3 _display _width _height)))
    
(set jm_createBufferedImage (fn jm_createBufferedImage [this _bufferedImageArray _percent _scale]
        (var _size (length _bufferedImageArray))
        (var _scaledBufferedImageArray (array/new-filled _size nil))
        (var _bufferedImage nil)
        (var _imageData nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _bufferedImage (_bufferedImageArray _index))
            (set _imageData (JR/invoke _bufferedImage :jm_getImageData))
            (var _newWidth (JR/idiv (JR/i32 (* (_imageData :f_width) _percent)) 100))
            (var _newHeight (JR/idiv (JR/i32 (* (_imageData :f_height) _percent)) 100))
            (set (_scaledBufferedImageArray _index) (JR/invoke this :jm_createBufferedImage5 _bufferedImage _newWidth _newHeight _scale)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _scaledBufferedImageArray))
    
(set jm_createBufferedImage2 (fn jm_createBufferedImage2 [this _bufferedImageArray _percent _scale]
        (var _size (length _bufferedImageArray))
        (var _scaledBufferedImageArray (array/new-filled _size nil))
        (var _bufferedImage nil)
        (var _imageData nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _bufferedImage (_bufferedImageArray _index))
            (set _imageData (JR/invoke _bufferedImage :jm_getImageData))
            (var _newWidth (JR/d2i (* (_imageData :f_width) _percent)))
            (var _newHeight (JR/d2i (* (_imageData :f_height) _percent)))
            (set (_scaledBufferedImageArray _index) (JR/invoke this :jm_createBufferedImage5 _bufferedImage _newWidth _newHeight _scale)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _scaledBufferedImageArray))
    
(set jm_createBufferedImage3 (fn jm_createBufferedImage3 [this _bufferedImageArray _width _height _scale]
        (var _size (length _bufferedImageArray))
        (var _scaledBufferedImageArray (array/new-filled _size nil))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set (_scaledBufferedImageArray _index) (JR/invoke this :jm_createBufferedImage5 (_bufferedImageArray _index) _width _height _scale)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _scaledBufferedImageArray))
    
(set jm_createBufferedImage4 (fn jm_createBufferedImage4 [this _bufferedImage _newWidth _newHeight]
        (JR/invoke this :jm_createBufferedImage5 _bufferedImage _newWidth _newHeight true)))
    
(set jm_createBufferedImage5 (fn jm_createBufferedImage5 [this _bufferedImage _newWidth _newHeight _scale]
        (JR/invoke this :jm_createBufferedImage6 _bufferedImage _newWidth _newHeight _scale false)))
    
(set jm_createBufferedImage6 (fn jm_createBufferedImage6 [this _bufferedImage _newWidth _newHeight _scale _allowTranslate]
        (var _imageData (JR/invoke _bufferedImage :jm_getImageData))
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
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_appendfloat _width) :jm_append ((this :f_commonSeps) :f_FORWARD_SLASH)) :jm_appendfloat _height) :jm_append ((this :f_commonSeps) :f_COLON)) :jm_appendint _newWidth) :jm_append ((this :f_commonSeps) :f_FORWARD_SLASH)) :jm_appendint _newHeight) :jm_append ((this :f_commonSeps) :f_COLON)) :jm_appendfloat _widthRatio) :jm_append ((this :f_commonSeps) :f_FORWARD_SLASH)) :jm_appendfloat _heightRatio) :jm_toString) this (this :f_CREATE_BUFFERED_IMAGE))
        (var _dx 0)
        (var _dy 0)
        (if (and (not _scale) _allowTranslate)
            (do
            (set _dx (/ (- _newWidth _width) 2))
            (set _dy (/ (- _newHeight _height) 2))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Translate dx: ") :jm_appendfloat _dx) :jm_append " dy: ") :jm_appendfloat _dy) :jm_toString) this (this :f_CREATE_BUFFERED_IMAGE))))
        (var _newBufferedImage (Image/jnew_3 (JR/invoke (BareMain/jstatic_shell) :jm_getDisplay) _newWidth _newHeight))
        (var _gc (GC/jnew_1 _newBufferedImage))
        (var _affineTransform (Transform/jnew_1 (JR/invoke _gc :jm_getDevice)))
        (JR/invoke _affineTransform :jm_scale _ratioX _ratioY)
        (JR/invoke _affineTransform :jm_translate _dx _dy)
        (JR/invoke _gc :jm_setTransform _affineTransform)
        (JR/invoke _gc :jm_setAntialias (SWT/jstatic_ON))
        (JR/invoke _gc :jm_setInterpolation (SWT/jstatic_HIGH))
        (JR/invoke _gc :jm_drawImage _bufferedImage 0 0 ((JR/invoke _bufferedImage :jm_getBounds) :f_width) ((JR/invoke _bufferedImage :jm_getBounds) :f_height) 0 0 _newWidth _newHeight)
        (JR/invoke _gc :jm_dispose)
        _newBufferedImage))
    
(set jm_drawTransformedImage (fn jm_drawTransformedImage [this _image _parent _dx _dy _width _height]
        (var _imageCanvas (Canvas/jnew_2 _parent (SWT/jstatic_NONE)))
        (JR/invoke _imageCanvas :jm_addPaintListener (let [janonymousThis (PaintListener/jnew_0)] (put janonymousThis :jm_paintControl_1 (fn [janonymousThis _event]
                (var _gc (_event :f_gc))
                (var _affineTransform (Transform/jnew_1 (JR/invoke _gc :jm_getDevice)))
                (JR/invoke _affineTransform :jm_translate _dx _dy)
                (JR/invoke _gc :jm_setAntialias (SWT/jstatic_ON))
                (JR/invoke _gc :jm_setInterpolation (SWT/jstatic_HIGH))
                (JR/invoke _gc :jm_drawImage _image 0 0 ((JR/invoke _image :jm_getBounds) :f_width) ((JR/invoke _image :jm_getBounds) :f_height) 0 0 _width _height))) (put janonymousThis :jm_paintControl (get janonymousThis :jm_paintControl_1)) janonymousThis))
        _imageCanvas))
    
(set jm_toString_1 (fn jm_toString_1 [this _bufferedImage]
        (var _commonLabels (CommonLabels/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (var _imageData (JR/invoke _bufferedImage :jm_getImageData))
        (JR/invoke _stringBuffer :jm_append " org.eclipse.swt.graphics.Image: ")
        (JR/invoke _stringBuffer :jm_append (_commonLabels :f_WIDTH_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (_imageData :f_width))
        (JR/invoke _stringBuffer :jm_append (_commonLabels :f_HEIGHT_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (_imageData :f_height))
        (JR/invoke _stringBuffer :jm_append " Type: ")
        (JR/invoke _stringBuffer :jm_appendint (_imageData :f_type))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "ImageUtil" :java-interfaces [] :jm_create jm_create :jm_create_2 jm_create :jm_createBufferedImage jm_createBufferedImage :jm_createBufferedImage_3 jm_createBufferedImage :jm_createBufferedImage2 jm_createBufferedImage2 :jm_createBufferedImage2_3 jm_createBufferedImage2 :jm_createBufferedImage3 jm_createBufferedImage3 :jm_createBufferedImage3_4 jm_createBufferedImage3 :jm_createBufferedImage4 jm_createBufferedImage4 :types_jm_createBufferedImage4_3 ["Any" "Image" "INT" "INT" ]  :jm_createBufferedImage4_3 jm_createBufferedImage4 :jm_createBufferedImage5 jm_createBufferedImage5 :types_jm_createBufferedImage5_4 ["Any" "Image" "INT" "INT" "BOOLEAN" ]  :jm_createBufferedImage5_4 jm_createBufferedImage5 :jm_createBufferedImage6 jm_createBufferedImage6 :types_jm_createBufferedImage6_5 ["Any" "Image" "INT" "INT" "BOOLEAN" "BOOLEAN" ]  :jm_createBufferedImage6_5 jm_createBufferedImage6 :jm_drawTransformedImage jm_drawTransformedImage :types_jm_drawTransformedImage_6 ["Any" "Image" "Composite" "INT" "INT" "INT" "INT" ]  :jm_drawTransformedImage_6 jm_drawTransformedImage :jm_toString_1 jm_toString_1 :types_jm_toString_1 ["Any" "Image" ] })


