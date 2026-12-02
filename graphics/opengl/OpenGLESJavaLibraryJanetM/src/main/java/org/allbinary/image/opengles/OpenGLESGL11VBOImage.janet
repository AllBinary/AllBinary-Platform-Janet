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
(defn- OpenGLLogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLLogUtil" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- GLUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/opengles/GLUtil" "jm_getInstance" args))
(import ./OpenGLESImage :as OpenGLESImage)

#This is not actually VBO impl
# Java class OpenGLESGL11VBOImage
(var jproto nil)
(var jnew_3 nil)
(var jm_initVertices nil)
(var jm_set nil)
(var jm_drawRegion nil)
(var jm_draw nil)

    
(set jnew_3 (fn jnew_3 [_image _bitmapFactory _textureFactory]
    (var this (JR/constructorTable @{:jclass "OpenGLESGL11VBOImage" :jname "org.allbinary.image.opengles.OpenGLESGL11VBOImage" :f_glUtil nil :f_textureVertexFloatBuffer nil :f_regionRectangleFloatArray nil :f_regionRectangleVertexFloatBuffer nil :f_regionTextureRectangleFloatArray nil :f_regionTextureVertexFloatBuffer nil} jproto))
        (JR/initReceiver this OpenGLESImage/jproto OpenGLESImage/jnew_3 _image _bitmapFactory _textureFactory)
    (put this :f_glUtil (GLUtil/jm_getInstance))
    (put this :f_textureVertexFloatBuffer (JR/invoke (JR/invoke (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 2))) :jm_order (ByteOrder/jm_nativeOrder)) :jm_asFloatBuffer))
    (put this :f_regionRectangleFloatArray @[0 0 0 0 0 0 0 0 0 0 0 0])
    (put this :f_regionRectangleVertexFloatBuffer (JR/invoke (JR/invoke (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 3))) :jm_order (ByteOrder/jm_nativeOrder)) :jm_asFloatBuffer))
    (put this :f_regionTextureRectangleFloatArray (JR/tagArray "F" (array/new-filled 8 0.0)))
    (put this :f_regionTextureVertexFloatBuffer (JR/invoke (JR/invoke (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 2))) :jm_order (ByteOrder/jm_nativeOrder)) :jm_asFloatBuffer))
        (JR/invoke this :jm_initVertices)
        (JR/invoke (this :f_regionRectangleVertexFloatBuffer) :jm_put (FloatBuffer/jm_wrap (this :f_regionRectangleFloatArray)))
        (JR/invoke (this :f_regionTextureVertexFloatBuffer) :jm_put (FloatBuffer/jm_wrap (this :f_regionTextureRectangleFloatArray)))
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
            (JR/invoke (OpenGLLogUtil/jm_getInstance) :jm_logError _gl10 this)))))
    
(set jm_drawRegion (fn jm_drawRegion [this _gl _viewHeight _x_src _y_src _width _height _x _y _z]
        (set ((this :f_regionRectangleFloatArray) 0) _x)
        (set ((this :f_regionRectangleFloatArray) 7) (JR/i32 (- _viewHeight _y)))
        (set ((this :f_regionRectangleFloatArray) 1) (- ((this :f_regionRectangleFloatArray) 7) _height))
        (set ((this :f_regionRectangleFloatArray) 3) (+ _x _width))
        (set ((this :f_regionRectangleFloatArray) 4) ((this :f_regionRectangleFloatArray) 1))
        (set ((this :f_regionRectangleFloatArray) 6) _x)
        (set ((this :f_regionRectangleFloatArray) 9) ((this :f_regionRectangleFloatArray) 3))
        (set ((this :f_regionRectangleFloatArray) 10) ((this :f_regionRectangleFloatArray) 7))
        (set ((this :f_regionTextureRectangleFloatArray) 0) (/ _x_src (JR/invoke this :jm_getWidth)))
        (set ((this :f_regionTextureRectangleFloatArray) 1) (/ (+ _y_src _height) (JR/invoke this :jm_getHeight)))
        (set ((this :f_regionTextureRectangleFloatArray) 2) (/ (+ _x_src _width) (JR/invoke this :jm_getWidth)))
        (set ((this :f_regionTextureRectangleFloatArray) 3) ((this :f_regionTextureRectangleFloatArray) 1))
        (set ((this :f_regionTextureRectangleFloatArray) 4) ((this :f_regionTextureRectangleFloatArray) 0))
        (set ((this :f_regionTextureRectangleFloatArray) 5) (/ _y_src (JR/invoke this :jm_getHeight)))
        (set ((this :f_regionTextureRectangleFloatArray) 6) ((this :f_regionTextureRectangleFloatArray) 2))
        (set ((this :f_regionTextureRectangleFloatArray) 7) ((this :f_regionTextureRectangleFloatArray) 5))
        (JR/invoke (this :f_glUtil) :jm_position (this :f_regionRectangleVertexFloatBuffer) 0)
        (JR/invoke _gl :jm_glVertexPointer 3 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionRectangleVertexFloatBuffer))
        (JR/invoke _gl :jm_glEnableClientState (GL10/jstatic_GL_VERTEX_ARRAY))
        (JR/invoke _gl :jm_glEnable (GL10/jstatic_GL_TEXTURE_2D))
        (JR/invoke _gl :jm_glBindTexture (GL10/jstatic_GL_TEXTURE_2D) ((this :f_openGLESImageProperties) :f_textureID))
        (JR/invoke _gl :jm_glEnableClientState (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
        (JR/invoke (this :f_glUtil) :jm_position (this :f_regionTextureVertexFloatBuffer) 0)
        (JR/invoke _gl :jm_glTexCoordPointer 2 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionTextureVertexFloatBuffer))
        (JR/invoke _gl :jm_glDrawArrays (GL10/jstatic_GL_TRIANGLE_STRIP) 0 4)
        (JR/invoke _gl :jm_glDisableClientState (GL10/jstatic_GL_VERTEX_ARRAY))
        (JR/invoke _gl :jm_glDisableClientState (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
        (JR/invoke _gl :jm_glDisable (GL10/jstatic_GL_TEXTURE_2D))))
    
(set jm_draw (fn jm_draw [this _gl _x _y _z]
        (set ((this :f_regionRectangleFloatArray) 0) _x)
        (set ((this :f_regionRectangleFloatArray) 7) (JR/i32 (- (JR/invoke (DisplayInfoSingleton/jm_getInstance) :jm_getLastHeight) _y)))
        (set ((this :f_regionRectangleFloatArray) 1) (- ((this :f_regionRectangleFloatArray) 7) (JR/invoke this :jm_getHeight)))
        (set ((this :f_regionRectangleFloatArray) 3) (JR/i32 (+ _x (JR/invoke this :jm_getWidth))))
        (set ((this :f_regionRectangleFloatArray) 4) ((this :f_regionRectangleFloatArray) 1))
        (set ((this :f_regionRectangleFloatArray) 6) _x)
        (set ((this :f_regionRectangleFloatArray) 9) ((this :f_regionRectangleFloatArray) 3))
        (set ((this :f_regionRectangleFloatArray) 10) ((this :f_regionRectangleFloatArray) 7))
        (JR/invoke (this :f_glUtil) :jm_position (this :f_regionRectangleVertexFloatBuffer) 0)
        (JR/invoke _gl :jm_glVertexPointer 3 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionRectangleVertexFloatBuffer))
        (JR/invoke _gl :jm_glEnableClientState (GL10/jstatic_GL_VERTEX_ARRAY))
        (JR/invoke _gl :jm_glEnable (GL10/jstatic_GL_TEXTURE_2D))
        (JR/invoke _gl :jm_glBindTexture (GL10/jstatic_GL_TEXTURE_2D) ((this :f_openGLESImageProperties) :f_textureID))
        (JR/invoke _gl :jm_glEnableClientState (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
        (JR/invoke (this :f_glUtil) :jm_position (this :f_textureVertexFloatBuffer) 0)
        (JR/invoke _gl :jm_glTexCoordPointer 2 (GL10/jstatic_GL_FLOAT) 0 (this :f_textureVertexFloatBuffer))
        (JR/invoke _gl :jm_glDrawArrays (GL10/jstatic_GL_TRIANGLE_STRIP) 0 4)
        (JR/invoke _gl :jm_glDisableClientState (GL10/jstatic_GL_VERTEX_ARRAY))
        (JR/invoke _gl :jm_glDisableClientState (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
        (JR/invoke _gl :jm_glDisable (GL10/jstatic_GL_TEXTURE_2D))))

(set jproto (table/setproto @{:java-type "OpenGLESGL11VBOImage" :java-interfaces [] :jm_initVertices jm_initVertices :jm_initVertices_0 jm_initVertices :jm_set jm_set :types_jm_set_1 ["Any" "GL" ]  :jm_set_1 jm_set :jm_drawRegion jm_drawRegion :types_jm_drawRegion_9 ["Any" "GL10" "INT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "INT" "INT" "INT" ]  :jm_drawRegion_9 jm_drawRegion :jm_draw jm_draw :types_jm_draw_4 ["Any" "GL10" "INT" "INT" "INT" ]  :jm_draw_4 jm_draw} OpenGLESImage/jproto))


