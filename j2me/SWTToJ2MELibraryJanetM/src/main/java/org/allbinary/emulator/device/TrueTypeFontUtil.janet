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
# package org.allbinary.emulator.device

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Image/jm_createImageFromInputStream [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Image" "jm_createImageFromInputStream" args))
(defn- Image/jm_createImage [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Image" "jm_createImage" args))
(defn- SWT/jstatic_IMAGE_PNG [& args] (JR/call jfile "../../../../org/eclipse/swt/SWT" "jstatic_IMAGE_PNG" args))
(defn- ImageData/jnew_4 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/ImageData" "jnew_4" args))
(defn- ImageLoader/jnew_0 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/ImageLoader" "jnew_0" args))
(defn- PaletteData/jnew_3 [& args] (JR/call jfile "../../../../org/eclipse/swt/graphics/PaletteData" "jnew_3" args))
(defn- AvianUtil/jm_isAvian [& args] (JR/call jfile "../../../../org/allbinary/AvianUtil" "jm_isAvian" args))
(defn- ResourceUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/data/resource/ResourceUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- CanvasStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/CanvasStrings" "jm_getInstance" args))
(defn- OpenGLCapabilities/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLCapabilities" "jm_getInstance" args))
(defn- PreResourceImageUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/PreResourceImageUtil" "jm_getInstance" args))
(defn- OpenGLESImage/jstatic_NULL_OPENGL_IMAGE [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLESImage" "jstatic_NULL_OPENGL_IMAGE" args))
(defn- PreLogUtil/jm_putOE [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_putOE" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ./TrueTypeFontUtilBase :as TrueTypeFontUtilBase)
(defn- SWT/jstatic_IMAGE_PNG [& args] (JR/call jfile "./SWT" "jstatic_IMAGE_PNG" args))

#TTF
# Java class TrueTypeFontUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getFontBitmapGL nil)
(var jm_saveFontAtlasAsFile nil)
(var jm_getFontBitmap nil)
(var jm_getFontWidths nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "TrueTypeFontUtil" :f_preResourceImageUtil nil :f_widthFloatArray nil :f_fontImage nil :f_widthScale 0.0} jproto))
    (put this :f_preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
    
    (put this :f_fontImage (OpenGLESImage/jstatic_NULL_OPENGL_IMAGE))
    
        (JR/superInit this (TrueTypeFontUtilBase/jnew_1 2))
        (if (AvianUtil/jm_isAvian)
            (do
            (set (this :f_widthFloatArray) @[1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 961.0 961.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 952.0 952.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0]))
            (do
            (set (this :f_widthFloatArray) @[1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0])))
        (set (this :f_widthScale) (if (= (this :f_scale) 2) 1.2 1))
    this))
    
(set jm_getFontBitmapGL (fn jm_getFontBitmapGL [this _gl _filename _cellSize _basicColor]
    (label jreturn
        (try
            (do
            (if (= (this :f_fontImage) (OpenGLESImage/jstatic_NULL_OPENGL_IMAGE))
                (do
                (var _canvasStrings (CanvasStrings/jm_getInstance))
                (var _openGLCapabilities (OpenGLCapabilities/jm_getInstance))
                (if (and (:jm_isTextureSizeValid _openGLCapabilities 1024) (= (this :f_scale) 2))
                    (do
                    (var _FONT_ATLAS_1024 "/font_1024.png")
                    (var _image (Image/jm_createImageFromInputStream (:jm_getResourceAsStream (ResourceUtil/jm_getInstance) _FONT_ATLAS_1024)))
                    (:jm_setName _image (_canvasStrings :f_FONT_ATLAS))
                    (set (this :f_fontImage) (:jm_encapsulate (this :f_preResourceImageUtil) _image)))
                    (if (:jm_isTextureSizeValid _openGLCapabilities 512)
                    (do
                    (var _FONT_ATLAS_512 "/font_512.png")
                    (var _image (Image/jm_createImageFromInputStream (:jm_getResourceAsStream (ResourceUtil/jm_getInstance) _FONT_ATLAS_512)))
                    (:jm_setName _image (_canvasStrings :f_FONT_ATLAS))
                    (set (this :f_fontImage) (:jm_encapsulate (this :f_preResourceImageUtil) _image)))
                    (do
                    (var _FONT_ATLAS_512 "/font_512.png")
                    (var _image (Image/jm_createImageFromInputStream (:jm_getResourceAsStream (ResourceUtil/jm_getInstance) _FONT_ATLAS_512)))
                    (:jm_setName _image (_canvasStrings :f_FONT_ATLAS))
                    (set (this :f_fontImage) (:jm_encapsulate (this :f_preResourceImageUtil) _image)))))
                (return jreturn (this :f_fontImage)))
                (do
                (return jreturn (this :f_fontImage)))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (PreLogUtil/jm_putOE (_commonStrings :f_EXCEPTION) this (_commonStrings :f_EXCEPTION) _e)
            (error (JR/newException "RuntimeException"))))))))
    
(set jm_saveFontAtlasAsFile (fn jm_saveFontAtlasAsFile [this]
        (var _image (:jm_getFontBitmap this nil (this :f_cellSize) ((BasicColorFactory/jm_getInstance) :f_WHITE)))
        (var _imageLoader (ImageLoader/jnew_0))
        (var _width (:jm_getWidth _image))
        (var _height (:jm_getHeight _image))
        (var _pixels (array/new-filled (JR/i32 (* _width _height)) 0))
        (:jm_getRGB _image _pixels 0 _width 0 0 _width _height)
        (var _imageData (ImageData/jnew_4 _width _height 32 (PaletteData/jnew_3 0xFF0000 0xFF00 0xFF)))
        (do
            (var _index 0)
            (while (< _index (length _pixels))
                (do
            (set (_pixels _index) (band (_pixels _index) 0xFFFFFF)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (do
            (var _row 0)
            (while (< _row _height)
                (do
            (:jm_setPixels _imageData 0 _row _width _pixels (JR/i32 (* _row _width))))
                (do (set _row (JR/i32 (+ _row 1))))))
        (set (_imageData :f_transparentPixel) (:jm_getPixel _imageData 0 0))
        (set (_imageLoader :f_data) @[_imageData])
        (:jm_save _imageLoader (JR/i32 (+ ((CommonSeps/jm_getInstance) :f_PERIOD) ((CanvasStrings/jm_getInstance) :f_FONT_ATLAS))) (SWT/jstatic_IMAGE_PNG))))
    
(set jm_getFontBitmap (fn jm_getFontBitmap [this _filename _cellSize _basicColor]
    (label jreturn
        (var _cellsPerRow2 (JR/i32 (* (this :f_CELLS_PER_ROW) 2)))
        (var _cellsPerRow3 (JR/i32 (* (this :f_CELLS_PER_ROW) 3)))
        (var _cellsPerRow4 (JR/i32 (* (this :f_CELLS_PER_ROW) 4)))
        (var _cellsPerRow5 (JR/i32 (* (this :f_CELLS_PER_ROW) 5)))
        (var _cellsPerRow6 (JR/i32 (* (this :f_CELLS_PER_ROW) 6)))
        (var _cellsPerRow7 (JR/i32 (* (this :f_CELLS_PER_ROW) 7)))
        (var _image (Image/jm_createImage (this :f_textureSize) (this :f_textureSize)))
        (var _graphics (:jm_getGraphics _image))
        (:jm_setColor _graphics (:jm_intValue _basicColor))
        (var _biggestHeight 0)
        (var _bounds (Rectangle/jnew_3 (:jm_createXY (PointFactory/jm_getInstance) 0 0) _cellSize _cellSize))
        (var _x 0)
        (var _y 0)
        (do
            (var _index 0)
            (while (< _index (this :f_size))
                (do
            (set ((this :f_characterArray) 0) (JR/className (this :f_pattern)))
            (set ((this :f__characterWidth) _index) (:jm_getMaxX _bounds))
            (if (> (JR/i32 (- (:jm_getMaxY _bounds) (JR/className (:jm_getPoint _bounds)))) _biggestHeight)
                (do
                (set _biggestHeight (JR/i32 (- (:jm_getMaxY _bounds) (JR/className (:jm_getPoint _bounds)))))))
            (set _x (JR/i32 (* (% _index (this :f_CELLS_PER_ROW)) _cellSize)))
            (set _x (JR/i32 (+ _x (brshift _cellSize 1))))
            (set _x (JR/i32 (- _x (brshift ((this :f__characterWidth) _index) 1))))
            (set _y (JR/i32 (- (brshift _cellSize 1))))
            (if (>= _index (this :f_CELLS_PER_ROW))
                (do
                (set _y (JR/i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow2)
                (do
                (set _y (JR/i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow3)
                (do
                (set _y (JR/i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow4)
                (do
                (set _y (JR/i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow5)
                (do
                (set _y (JR/i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow6)
                (do
                (set _y (JR/i32 (+ _y _cellSize)))))
            (if (>= _index _cellsPerRow7)
                (do
                (set _y (JR/i32 (+ _y _cellSize)))))
            (set _y (JR/i32 (+ _y _cellSize)))
            (set _y (JR/i32 (- _y (brshift _cellSize 2))))
            (:jm_drawChar _graphics ((this :f_characterArray) 0) _x _y 0))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _image))))
    
(set jm_getFontWidths (fn jm_getFontWidths [this _filename _fontSize]
    (label jreturn
        (var _commonStrings (CommonStrings/jm_getInstance))
        (do
            (var _index 0)
            (while (< _index (this :f_size))
                (do
            (set ((this :f_characterArray) 0) (JR/className (this :f_pattern)))
            (if (= ((this :f_characterArray) 0) (get " " 0))
                (do
                (set ((this :f__characterWidth) _index) (JR/idiv _fontSize 4)))
                (do
                (var _shortPatternIndex (JR/className (this :f_shortPattern)))
                (var _w (JR/i32 (+ (JR/d2i (/ ((this :f_widthFloatArray) _shortPatternIndex) 75)) 19)))
                (set ((this :f__characterWidth) _index) _w)
                (if (or (= ((this :f_characterArray) 0) (get "." 0)) (= ((this :f_characterArray) 0) (get "1" 0)))
                    (do
                    (set ((this :f__characterWidth) _index) (JR/i32 (+ ((this :f__characterWidth) _index) 4)))))
                (if (and (>= ((this :f_characterArray) 0) (get "a" 0)) (< ((this :f_characterArray) 0) (get "k" 0)))
                    (do
                    (set ((this :f__characterWidth) _index) (JR/i32 (- ((this :f__characterWidth) _index) 2)))))
                (if (and (>= ((this :f_characterArray) 0) (get "k" 0)) (< ((this :f_characterArray) 0) (get "v" 0)))
                    (do
                    (set ((this :f__characterWidth) _index) (JR/i32 (- ((this :f__characterWidth) _index) 4)))))
                (if (and (>= ((this :f_characterArray) 0) (get "v" 0)) (< ((this :f_characterArray) 0) (get "z" 0)))
                    (do
                    (set ((this :f__characterWidth) _index) (JR/i32 (- ((this :f__characterWidth) _index) 8)))))
                (if (= ((this :f_characterArray) 0) (get "D" 0))
                    (do
                    (set ((this :f__characterWidth) _index) (JR/i32 (- ((this :f__characterWidth) _index) 4)))))
                (if (and (>= ((this :f_characterArray) 0) (get "A" 0)) (<= ((this :f_characterArray) 0) (get "Z" 0)))
                    (do
                    (set ((this :f__characterWidth) _index) (JR/i32 (- ((this :f__characterWidth) _index) 2)))))))
            (set ((this :f__characterWidth) _index) (* ((this :f__characterWidth) _index) (this :f_widthScale))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn (this :f__characterWidth)))))

(set jproto (table/setproto @{:jm_getFontBitmapGL jm_getFontBitmapGL :jm_saveFontAtlasAsFile jm_saveFontAtlasAsFile :jm_getFontBitmap jm_getFontBitmap :jm_getFontWidths jm_getFontWidths} TrueTypeFontUtilBase/jproto))


