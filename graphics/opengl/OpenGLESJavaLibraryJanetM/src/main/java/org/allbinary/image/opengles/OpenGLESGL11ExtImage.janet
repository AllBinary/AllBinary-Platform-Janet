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

#Many devices don't support this even though it is supposed to
# Java class OpenGLESGL11ExtImage
(var jproto nil)
(var jnew_3 nil)
(var jm_onDisplayChangeEvent nil)
(var jm_set nil)
(var jm_draw nil)

    
(set jnew_3 (fn jnew_3 [_image _bitmapFactory _textureFactory]
    (var this (JR/constructorTable @{:jclass "OpenGLESGL11ExtImage" :jname "org.allbinary.image.opengles.OpenGLESGL11ExtImage" :f_logUtil nil :f_a 0 :f_rectangle nil} jproto))
        (JR/initReceiver this OpenGLESImage/jproto OpenGLESImage/jnew_3 _image _bitmapFactory _textureFactory)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
        (JR/invoke this :jm_onDisplayChangeEvent ((DisplayInfoSingleton/jm_getInstance) :f_displayChangeEvent))
        (set (this :f_rectangle) @[0 (JR/invoke this :jm_getHeight) (JR/invoke this :jm_getWidth) (JR/i32 (- (JR/invoke this :jm_getHeight)))])
    this))
    
(set jm_onDisplayChangeEvent (fn jm_onDisplayChangeEvent [this _displayChangeEvent]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "onResize")
            (set (this :f_a) (JR/i32 (- (JR/invoke (DisplayInfoSingleton/jm_getInstance) :jm_getLastHeight) (JR/invoke this :jm_getHeight)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "onResize" _e))))))
    
(set jm_set (fn jm_set [this _gl]
        (JR/invoke this :jm_onDisplayChangeEvent ((DisplayInfoSingleton/jm_getInstance) :f_displayChangeEvent))
        (var _gl11 _gl)
        (if (JR/invokeFrom OpenGLESImage/jproto this :jm_initTexture _gl11)
            (do
            (JR/invoke (this :f_textureFactory) :jm_load _gl11 (GL10/jstatic_GL_TEXTURE_2D) 0 this 0 true)
            (JR/invoke _gl11 :jm_glTexParameteriv (GL10/jstatic_GL_TEXTURE_2D) (GL11Ext/jstatic_GL_TEXTURE_CROP_RECT_OES) (this :f_rectangle) 0)
            (JR/invoke _gl11 :jm_glDisable (GL10/jstatic_GL_TEXTURE_2D))
            (JR/invoke (OpenGLLogUtil/jm_getInstance) :jm_logError _gl11 this)))))
    
(set jm_draw (fn jm_draw [this _gl _x _y _z]
        (JR/invoke _gl :jm_glEnable (GL10/jstatic_GL_TEXTURE_2D))
        (JR/invoke _gl :jm_glBindTexture (GL10/jstatic_GL_TEXTURE_2D) ((this :f_openGLESImageProperties) :f_textureID))
        (var _gl11Ext _gl)
        (JR/invoke _gl11Ext :jm_glDrawTexfOES _x (JR/i32 (- (this :f_a) _y)) _z (JR/invoke this :jm_getWidth) (JR/invoke this :jm_getHeight))
        (JR/invoke _gl :jm_glDisable (GL10/jstatic_GL_TEXTURE_2D))))

(set jproto (table/setproto @{:java-type "OpenGLESGL11ExtImage" :java-interfaces [] :jm_onDisplayChangeEvent jm_onDisplayChangeEvent :types_jm_onDisplayChangeEvent_1 ["Any" "DisplayChangeEvent" ]  :jm_onDisplayChangeEvent_1 jm_onDisplayChangeEvent :jm_set jm_set :types_jm_set_1 ["Any" "GL" ]  :jm_set_1 jm_set :jm_draw jm_draw :types_jm_draw_4 ["Any" "GL10" "INT" "INT" "INT" ]  :jm_draw_4 jm_draw} OpenGLESImage/jproto))


