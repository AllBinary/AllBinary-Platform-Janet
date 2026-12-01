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
(defn- GL10/jstatic_GL_TEXTURE_2D [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_TEXTURE_2D" args))
(defn- GL11Ext/jstatic_GL_TEXTURE_CROP_RECT_OES [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL11Ext" "jstatic_GL_TEXTURE_CROP_RECT_OES" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- OpenGLLogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLLogUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(import ./OpenGLESImage :as OpenGLESImage)
(defn- GL10/jstatic_GL_TEXTURE_2D [& args] (JR/call jfile "./GL10" "jstatic_GL_TEXTURE_2D" args))

#Many devices don't support this even though it is supposed to
# Java class OpenGLESGL11ExtImage
(var jproto nil)
(var jnew_3 nil)
(var jm_onDisplayChangeEvent nil)
(var jm_set nil)
(var jm_draw nil)

    
(set jnew_3 (fn jnew_3 [_image _bitmapFactory _textureFactory]
    (var this (table/setproto @{:jclass "OpenGLESGL11ExtImage" :f_logUtil nil :f_a 0 :f_rectangle nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
        (JR/superInit this (OpenGLESImage/jnew_3 _image _bitmapFactory _textureFactory))
        (:jm_onDisplayChangeEvent this ((DisplayInfoSingleton/jm_getInstance) :f_displayChangeEvent))
        (set (this :f_rectangle) @[0 (:jm_getHeight this) (:jm_getWidth this) (JR/i32 (- (:jm_getHeight this)))])
    this))
    
(set jm_onDisplayChangeEvent (fn jm_onDisplayChangeEvent [this _displayChangeEvent]
        (try
            (do
            (:jm_putF (this :f_logUtil) ((this :f_commonStrings) :f_START) this "onResize")
            (set (this :f_a) (JR/i32 (- (:jm_getLastHeight (DisplayInfoSingleton/jm_getInstance)) (:jm_getHeight this)))))
            ([_e] (do
            (:jm_put (this :f_logUtil) ((this :f_commonStrings) :f_EXCEPTION) this "onResize" _e))))))
    
(set jm_set (fn jm_set [this _gl]
        (:jm_onDisplayChangeEvent this ((DisplayInfoSingleton/jm_getInstance) :f_displayChangeEvent))
        (var _gl11 _gl)
        (if ((get OpenGLESImage/jproto :jm_initTexture) this _gl11)
            (do
            (JR/className (this :f_textureFactory))
            (:jm_glTexParameteriv _gl11 (GL10/jstatic_GL_TEXTURE_2D) (GL11Ext/jstatic_GL_TEXTURE_CROP_RECT_OES) (this :f_rectangle) 0)
            (:jm_glDisable _gl11 (GL10/jstatic_GL_TEXTURE_2D))
            (:jm_logError (OpenGLLogUtil/jm_getInstance) _gl11 this)))))
    
(set jm_draw (fn jm_draw [this _gl _x _y _z]
        (:jm_glEnable _gl (GL10/jstatic_GL_TEXTURE_2D))
        (:jm_glBindTexture _gl (GL10/jstatic_GL_TEXTURE_2D) ((this :f_openGLESImageProperties) :f_textureID))
        (var _gl11Ext _gl)
        (:jm_glDrawTexfOES _gl11Ext _x (JR/i32 (- (this :f_a) _y)) _z (:jm_getWidth this) (:jm_getHeight this))
        (:jm_glDisable _gl (GL10/jstatic_GL_TEXTURE_2D))))

(set jproto (table/setproto @{:jm_onDisplayChangeEvent jm_onDisplayChangeEvent :jm_set jm_set :jm_draw jm_draw} OpenGLESImage/jproto))


