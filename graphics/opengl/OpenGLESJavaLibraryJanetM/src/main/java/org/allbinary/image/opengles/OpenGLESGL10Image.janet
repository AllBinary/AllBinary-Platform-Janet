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
(import ../../../../java/nio/ByteBuffer :as ByteBuffer)
(import ../../../../java/nio/ByteOrder :as ByteOrder)
(import ../../../../java/nio/FloatBuffer :as FloatBuffer)
(defn- GL10/jstatic_GL_FLOAT [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_FLOAT" args))
(defn- GL10/jstatic_GL_TRIANGLE_STRIP [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_TRIANGLE_STRIP" args))
(defn- GL10/jstatic_GL_VERTEX_ARRAY [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_VERTEX_ARRAY" args))
(defn- GL10/jstatic_GL_TEXTURE_COORD_ARRAY [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_TEXTURE_COORD_ARRAY" args))
(defn- GL10/jstatic_GL_TEXTURE_2D [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_TEXTURE_2D" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- OpenGLLogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLLogUtil" "jm_getInstance" args))
(defn- GLUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/opengles/GLUtil" "jm_getInstance" args))
(import ./OpenGLESImage :as OpenGLESImage)
(defn- OpenGLESImageDraw/jnew_0 [& args] (JR/call jfile "./OpenGLESImageDraw" "jnew_0" args))
(defn- OpenGLESImageDraw/jm_getInstance [& args] (JR/call jfile "./OpenGLESImageDraw" "jm_getInstance" args))

# Java class OpenGLESGL10Image
(var jproto nil)
(var jnew_3 nil)
(var jm_initVertices nil)
(var jm_set nil)
(var jm_drawRegion nil)
(var jm_draw nil)

    
(set jnew_3 (fn jnew_3 [_image _bitmapFactory _textureFactory]
    (var this (JR/constructorTable @{:jclass "OpenGLESGL10Image" :jname "org.allbinary.image.opengles.OpenGLESGL10Image" :f_textureVertexFloatBuffer nil :f_realOpenGLESImageDraw nil :f_openGLESImageDraw nil} jproto))
        (JR/initReceiver this OpenGLESImage/jproto OpenGLESImage/jnew_3 _image _bitmapFactory _textureFactory)
    (put this :f_textureVertexFloatBuffer (JR/invoke (JR/invoke (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 2))) :jm_order (ByteOrder/jm_nativeOrder)) :jm_asFloatBuffer))
    (put this :f_realOpenGLESImageDraw (let [janonymousThis (OpenGLESImageDraw/jnew_0)] (put janonymousThis :f_glUtil (GLUtil/jm_getInstance)) (put janonymousThis :f_displayInfoSingleton (DisplayInfoSingleton/jm_getInstance)) (put janonymousThis :f_textureVertexFloatBuffer (this :f_textureVertexFloatBuffer)) (put janonymousThis :f_regionTextureRectangleFloatArray (JR/tagArray "F" (array/new-filled 8 0.0))) (put janonymousThis :f_regionTextureVertexFloatBuffer (JR/invoke (JR/invoke (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 2))) :jm_order (ByteOrder/jm_nativeOrder)) :jm_asFloatBuffer)) (put janonymousThis :f_regionRectangleFloatArray @[0 0 0 0 0 0 0 0 0 0 0 0]) (put janonymousThis :f_regionRectangleVertexFloatBuffer (JR/invoke (JR/invoke (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 3))) :jm_order (ByteOrder/jm_nativeOrder)) :jm_asFloatBuffer)) (put janonymousThis :f_openGLESImageProperties (this :f_openGLESImageProperties)) (put janonymousThis :jm_drawRegion_9 (fn [janonymousThis _gl _viewHeight _x_src _y_src _width _height _x _y _z]
            (var _imageWidth (JR/invoke this :jm_getWidth))
            (var _imageHeight (JR/invoke this :jm_getHeight))
            (set ((this :f_regionRectangleFloatArray) 7) _viewHeight)
            (set ((this :f_regionRectangleFloatArray) 1) (JR/i32 (- ((this :f_regionRectangleFloatArray) 7) _height)))
            (set ((this :f_regionRectangleFloatArray) 3) _width)
            (set ((this :f_regionRectangleFloatArray) 4) ((this :f_regionRectangleFloatArray) 1))
            (set ((this :f_regionRectangleFloatArray) 9) ((this :f_regionRectangleFloatArray) 3))
            (set ((this :f_regionRectangleFloatArray) 10) ((this :f_regionRectangleFloatArray) 7))
            (set ((this :f_regionTextureRectangleFloatArray) 0) (JR/idiv _x_src _imageWidth))
            (set ((this :f_regionTextureRectangleFloatArray) 1) (JR/idiv (JR/add _y_src _height true) _imageHeight))
            (set ((this :f_regionTextureRectangleFloatArray) 2) (JR/idiv (JR/add _x_src _width true) _imageWidth))
            (set ((this :f_regionTextureRectangleFloatArray) 3) ((this :f_regionTextureRectangleFloatArray) 1))
            (set ((this :f_regionTextureRectangleFloatArray) 4) ((this :f_regionTextureRectangleFloatArray) 0))
            (set ((this :f_regionTextureRectangleFloatArray) 5) (JR/idiv _y_src _imageHeight))
            (set ((this :f_regionTextureRectangleFloatArray) 6) ((this :f_regionTextureRectangleFloatArray) 2))
            (set ((this :f_regionTextureRectangleFloatArray) 7) ((this :f_regionTextureRectangleFloatArray) 5))
            (var _u_center (/ (JR/add ((this :f_regionTextureRectangleFloatArray) 0) ((this :f_regionTextureRectangleFloatArray) 2) true) 2.0))
            (var _v_center (/ (JR/add ((this :f_regionTextureRectangleFloatArray) 5) ((this :f_regionTextureRectangleFloatArray) 1) true) 2.0))
            (JR/invoke (this :f_glUtil) :jm_rotateUVs (this :f_regionTextureRectangleFloatArray) (JR/i32 (- ((this :f_openGLESImageProperties) :f_angle))) _u_center _v_center)
            (JR/invoke _gl :jm_glPushMatrix)
            (var _imageProcessor (this :f_imageProcessor))
            (JR/invoke (this :f_openGLESImageTranslate) :jm_translate _gl this _x (JR/i32 (- _y)))
            (JR/invoke _imageProcessor :jm_scale _gl ((this :f_openGLESImageProperties) :f_scaleX) ((this :f_openGLESImageProperties) :f_scaleY))
            (JR/invoke _imageProcessor :jm_colorMask _gl ((this :f_openGLESImageProperties) :f_redf) ((this :f_openGLESImageProperties) :f_greenf) ((this :f_openGLESImageProperties) :f_bluef) ((this :f_openGLESImageProperties) :f_alphaf))
            (JR/invoke (this :f_openGLESImageTranslate) :jm_translate2 _gl this)
            (JR/invoke (this :f_regionRectangleVertexFloatBuffer) :jm_put (this :f_regionRectangleFloatArray))
            (JR/invoke (this :f_glUtil) :jm_position (this :f_regionRectangleVertexFloatBuffer) 0)
            (JR/invoke _gl :jm_glVertexPointer 3 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionRectangleVertexFloatBuffer))
            (JR/invoke _gl :jm_glEnableClientState (GL10/jstatic_GL_VERTEX_ARRAY))
            (JR/invoke _gl :jm_glEnable (GL10/jstatic_GL_TEXTURE_2D))
            (JR/invoke _gl :jm_glBindTexture (GL10/jstatic_GL_TEXTURE_2D) ((this :f_openGLESImageProperties) :f_textureID))
            (JR/invoke _gl :jm_glEnableClientState (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
            (JR/invoke (this :f_regionTextureVertexFloatBuffer) :jm_put (this :f_regionTextureRectangleFloatArray))
            (JR/invoke (this :f_glUtil) :jm_position (this :f_regionTextureVertexFloatBuffer) 0)
            (JR/invoke _gl :jm_glTexCoordPointer 2 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionTextureVertexFloatBuffer))
            (JR/invoke _gl :jm_glDrawArrays (GL10/jstatic_GL_TRIANGLE_STRIP) 0 4)
            (JR/invoke _gl :jm_glDisableClientState (GL10/jstatic_GL_VERTEX_ARRAY))
            (JR/invoke _gl :jm_glDisableClientState (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
            (JR/invoke _gl :jm_glDisable (GL10/jstatic_GL_TEXTURE_2D))
            (JR/invoke _gl :jm_glPopMatrix))) (put janonymousThis :jm_drawRegion (get janonymousThis :jm_drawRegion_9)) (put janonymousThis :jm_draw_4 (fn [janonymousThis _gl _x _y _z]
            (var _width (JR/invoke this :jm_getWidth))
            (var _height (JR/invoke this :jm_getHeight))
            (set ((this :f_regionRectangleFloatArray) 7) (JR/invoke (this :f_displayInfoSingleton) :jm_getLastHeight))
            (set ((this :f_regionRectangleFloatArray) 1) (JR/i32 (- ((this :f_regionRectangleFloatArray) 7) _height)))
            (set ((this :f_regionRectangleFloatArray) 3) _width)
            (set ((this :f_regionRectangleFloatArray) 4) ((this :f_regionRectangleFloatArray) 1))
            (set ((this :f_regionRectangleFloatArray) 9) ((this :f_regionRectangleFloatArray) 3))
            (set ((this :f_regionRectangleFloatArray) 10) ((this :f_regionRectangleFloatArray) 7))
            (set ((this :f_regionTextureRectangleFloatArray) 0) 0)
            (set ((this :f_regionTextureRectangleFloatArray) 1) 1)
            (set ((this :f_regionTextureRectangleFloatArray) 2) 1)
            (set ((this :f_regionTextureRectangleFloatArray) 3) 1)
            (set ((this :f_regionTextureRectangleFloatArray) 4) 0)
            (set ((this :f_regionTextureRectangleFloatArray) 5) 0)
            (set ((this :f_regionTextureRectangleFloatArray) 6) 1)
            (set ((this :f_regionTextureRectangleFloatArray) 7) 0)
            (JR/invoke _gl :jm_glPushMatrix)
            (JR/invoke (this :f_openGLESImageTranslate) :jm_translate _gl this _x (JR/i32 (- _y)))
            (var _imageProcessor (this :f_imageProcessor))
            (JR/invoke _imageProcessor :jm_scale _gl ((this :f_openGLESImageProperties) :f_scaleX) ((this :f_openGLESImageProperties) :f_scaleY))
            (JR/invoke _imageProcessor :jm_colorMask _gl ((this :f_openGLESImageProperties) :f_redf) ((this :f_openGLESImageProperties) :f_greenf) ((this :f_openGLESImageProperties) :f_bluef) ((this :f_openGLESImageProperties) :f_alphaf))
            (JR/invoke (this :f_openGLESImageTranslate) :jm_translate2 _gl this)
            (JR/invoke (this :f_regionRectangleVertexFloatBuffer) :jm_put (this :f_regionRectangleFloatArray))
            (JR/invoke (this :f_glUtil) :jm_position (this :f_regionRectangleVertexFloatBuffer) 0)
            (JR/invoke _gl :jm_glVertexPointer 3 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionRectangleVertexFloatBuffer))
            (JR/invoke _gl :jm_glEnableClientState (GL10/jstatic_GL_VERTEX_ARRAY))
            (JR/invoke _gl :jm_glEnable (GL10/jstatic_GL_TEXTURE_2D))
            (JR/invoke _gl :jm_glBindTexture (GL10/jstatic_GL_TEXTURE_2D) ((this :f_openGLESImageProperties) :f_textureID))
            (JR/invoke _gl :jm_glEnableClientState (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
            (JR/invoke (this :f_glUtil) :jm_rotateUVs (this :f_regionTextureRectangleFloatArray) (JR/i32 (- ((this :f_openGLESImageProperties) :f_angle))) 0.5 0.5)
            (JR/invoke (this :f_glUtil) :jm_position (this :f_textureVertexFloatBuffer) 0)
            (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put (this :f_regionTextureRectangleFloatArray))
            (JR/invoke (this :f_glUtil) :jm_position (this :f_textureVertexFloatBuffer) 0)
            (JR/invoke _gl :jm_glTexCoordPointer 2 (GL10/jstatic_GL_FLOAT) 0 (this :f_textureVertexFloatBuffer))
            (JR/invoke _gl :jm_glDrawArrays (GL10/jstatic_GL_TRIANGLE_STRIP) 0 4)
            (JR/invoke _gl :jm_glDisableClientState (GL10/jstatic_GL_VERTEX_ARRAY))
            (JR/invoke _gl :jm_glDisableClientState (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
            (JR/invoke _gl :jm_glDisable (GL10/jstatic_GL_TEXTURE_2D))
            (JR/invoke _gl :jm_glPopMatrix))) (put janonymousThis :jm_draw (get janonymousThis :jm_draw_4)) janonymousThis))
    (put this :f_openGLESImageDraw (OpenGLESImageDraw/jm_getInstance))
        (JR/invoke this :jm_initVertices)
    this))
    
(set jm_initVertices (fn jm_initVertices [this]
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put 0)
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put 1)
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put 1)
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put 1)
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put 0)
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put 0)
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put 1)
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_put 0)
        (JR/invoke (this :f_textureVertexFloatBuffer) :jm_rewind)))
    
(set jm_set (fn jm_set [this _gl]
        (var _gl10 _gl)
        (if (JR/invokeFrom OpenGLESImage/jproto this :jm_initTexture _gl10)
            (do
            (JR/invoke (this :f_textureFactory) :jm_load _gl10 (GL10/jstatic_GL_TEXTURE_2D) 0 this 0 true)
            (JR/invoke _gl10 :jm_glDisable (GL10/jstatic_GL_TEXTURE_2D))
            (set (this :f_openGLESImageDraw) (this :f_realOpenGLESImageDraw))
            (JR/invoke (OpenGLLogUtil/jm_getInstance) :jm_logError _gl10 this)))))
    
(set jm_drawRegion (fn jm_drawRegion [this _gl _viewHeight _x_src _y_src _width _height _x _y _z]
        (JR/invoke (this :f_openGLESImageDraw) :jm_drawRegion _gl _viewHeight _x_src _y_src _width _height _x _y _z)))
    
(set jm_draw (fn jm_draw [this _gl _x _y _z]
        (JR/invoke (this :f_openGLESImageDraw) :jm_draw _gl _x _y _z)))

(set jproto (table/setproto @{:java-type "OpenGLESGL10Image" :java-interfaces [] :jm_initVertices jm_initVertices :jm_initVertices_0 jm_initVertices :jm_set jm_set :types_jm_set_1 ["Any" "GL" ]  :jm_set_1 jm_set :jm_drawRegion jm_drawRegion :types_jm_drawRegion_9 ["Any" "GL10" "INT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "INT" "INT" "INT" ]  :jm_drawRegion_9 jm_drawRegion :jm_draw jm_draw :types_jm_draw_4 ["Any" "GL10" "INT" "INT" "INT" ]  :jm_draw_4 jm_draw} OpenGLESImage/jproto))


