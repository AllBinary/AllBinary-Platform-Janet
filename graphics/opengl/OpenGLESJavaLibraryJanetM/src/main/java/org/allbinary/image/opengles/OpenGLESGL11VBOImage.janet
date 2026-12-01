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
(defn- GL10/jstatic_GL_FLOAT [& args] (JR/call jfile "./GL10" "jstatic_GL_FLOAT" args))
(defn- GL10/jstatic_GL_TRIANGLE_STRIP [& args] (JR/call jfile "./GL10" "jstatic_GL_TRIANGLE_STRIP" args))
(defn- GL10/jstatic_GL_VERTEX_ARRAY [& args] (JR/call jfile "./GL10" "jstatic_GL_VERTEX_ARRAY" args))
(defn- GL10/jstatic_GL_TEXTURE_COORD_ARRAY [& args] (JR/call jfile "./GL10" "jstatic_GL_TEXTURE_COORD_ARRAY" args))
(defn- GL10/jstatic_GL_TEXTURE_2D [& args] (JR/call jfile "./GL10" "jstatic_GL_TEXTURE_2D" args))

#This is not actually VBO impl
# Java class OpenGLESGL11VBOImage
(var jproto nil)
(var jnew_3 nil)
(var jm_initVertices nil)
(var jm_set nil)
(var jm_drawRegion nil)
(var jm_draw nil)

    
(set jnew_3 (fn jnew_3 [_image _bitmapFactory _textureFactory]
    (var this (table/setproto @{:jclass "OpenGLESGL11VBOImage" :f_glUtil nil :f_textureVertexFloatBuffer nil :f_regionRectangleFloatArray nil :f_regionRectangleVertexFloatBuffer nil :f_regionTextureRectangleFloatArray nil :f_regionTextureVertexFloatBuffer nil} jproto))
    (put this :f_glUtil (GLUtil/jm_getInstance))
    (put this :f_textureVertexFloatBuffer (JR/className (JR/className (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 2))))))
    (put this :f_regionRectangleFloatArray @[0 0 0 0 0 0 0 0 0 0 0 0])
    (put this :f_regionRectangleVertexFloatBuffer (JR/className (JR/className (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 3))))))
    (put this :f_regionTextureRectangleFloatArray (array/new-filled 8 0.0))
    (put this :f_regionTextureVertexFloatBuffer (JR/className (JR/className (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 2))))))
        (JR/superInit this (OpenGLESImage/jnew_3 _image _bitmapFactory _textureFactory))
        (:jm_initVertices this)
        (:jm_put (this :f_regionRectangleVertexFloatBuffer) (FloatBuffer/jm_wrap (this :f_regionRectangleFloatArray)))
        (:jm_put (this :f_regionTextureVertexFloatBuffer) (FloatBuffer/jm_wrap (this :f_regionTextureRectangleFloatArray)))
    this))
    
(set jm_initVertices (fn jm_initVertices [this]
        (:jm_put (this :f_textureVertexFloatBuffer) 0)
        (:jm_put (this :f_textureVertexFloatBuffer) 1)
        (:jm_put (this :f_textureVertexFloatBuffer) 1)
        (:jm_put (this :f_textureVertexFloatBuffer) 1)
        (:jm_put (this :f_textureVertexFloatBuffer) 0)
        (:jm_put (this :f_textureVertexFloatBuffer) 0)
        (:jm_put (this :f_textureVertexFloatBuffer) 1)
        (:jm_put (this :f_textureVertexFloatBuffer) 0)
        (:jm_rewind (this :f_textureVertexFloatBuffer))))
    
(set jm_set (fn jm_set [this _gl]
        (var _gl10 _gl)
        (if ((get OpenGLESImage/jproto :jm_initTexture) this _gl10)
            (do
            (JR/className (this :f_textureFactory))
            (:jm_glDisable _gl10 (GL10/jstatic_GL_TEXTURE_2D))
            (:jm_logError (OpenGLLogUtil/jm_getInstance) _gl10 this)))))
    
(set jm_drawRegion (fn jm_drawRegion [this _gl _viewHeight _x_src _y_src _width _height _x _y _z]
        (set ((this :f_regionRectangleFloatArray) 0) _x)
        (set ((this :f_regionRectangleFloatArray) 7) (JR/i32 (- _viewHeight _y)))
        (set ((this :f_regionRectangleFloatArray) 1) (- ((this :f_regionRectangleFloatArray) 7) _height))
        (set ((this :f_regionRectangleFloatArray) 3) (+ _x _width))
        (set ((this :f_regionRectangleFloatArray) 4) ((this :f_regionRectangleFloatArray) 1))
        (set ((this :f_regionRectangleFloatArray) 6) _x)
        (set ((this :f_regionRectangleFloatArray) 9) ((this :f_regionRectangleFloatArray) 3))
        (set ((this :f_regionRectangleFloatArray) 10) ((this :f_regionRectangleFloatArray) 7))
        (set ((this :f_regionTextureRectangleFloatArray) 0) (/ _x_src (:jm_getWidth this)))
        (set ((this :f_regionTextureRectangleFloatArray) 1) (/ (+ _y_src _height) (:jm_getHeight this)))
        (set ((this :f_regionTextureRectangleFloatArray) 2) (/ (+ _x_src _width) (:jm_getWidth this)))
        (set ((this :f_regionTextureRectangleFloatArray) 3) ((this :f_regionTextureRectangleFloatArray) 1))
        (set ((this :f_regionTextureRectangleFloatArray) 4) ((this :f_regionTextureRectangleFloatArray) 0))
        (set ((this :f_regionTextureRectangleFloatArray) 5) (/ _y_src (:jm_getHeight this)))
        (set ((this :f_regionTextureRectangleFloatArray) 6) ((this :f_regionTextureRectangleFloatArray) 2))
        (set ((this :f_regionTextureRectangleFloatArray) 7) ((this :f_regionTextureRectangleFloatArray) 5))
        (:jm_position (this :f_glUtil) (this :f_regionRectangleVertexFloatBuffer) 0)
        (:jm_glVertexPointer _gl 3 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionRectangleVertexFloatBuffer))
        (:jm_glEnableClientState _gl (GL10/jstatic_GL_VERTEX_ARRAY))
        (:jm_glEnable _gl (GL10/jstatic_GL_TEXTURE_2D))
        (:jm_glBindTexture _gl (GL10/jstatic_GL_TEXTURE_2D) ((this :f_openGLESImageProperties) :f_textureID))
        (:jm_glEnableClientState _gl (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
        (:jm_position (this :f_glUtil) (this :f_regionTextureVertexFloatBuffer) 0)
        (:jm_glTexCoordPointer _gl 2 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionTextureVertexFloatBuffer))
        (:jm_glDrawArrays _gl (GL10/jstatic_GL_TRIANGLE_STRIP) 0 4)
        (:jm_glDisableClientState _gl (GL10/jstatic_GL_VERTEX_ARRAY))
        (:jm_glDisableClientState _gl (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
        (:jm_glDisable _gl (GL10/jstatic_GL_TEXTURE_2D))))
    
(set jm_draw (fn jm_draw [this _gl _x _y _z]
        (set ((this :f_regionRectangleFloatArray) 0) _x)
        (set ((this :f_regionRectangleFloatArray) 7) (JR/i32 (- (:jm_getLastHeight (DisplayInfoSingleton/jm_getInstance)) _y)))
        (set ((this :f_regionRectangleFloatArray) 1) (- ((this :f_regionRectangleFloatArray) 7) (:jm_getHeight this)))
        (set ((this :f_regionRectangleFloatArray) 3) (JR/i32 (+ _x (:jm_getWidth this))))
        (set ((this :f_regionRectangleFloatArray) 4) ((this :f_regionRectangleFloatArray) 1))
        (set ((this :f_regionRectangleFloatArray) 6) _x)
        (set ((this :f_regionRectangleFloatArray) 9) ((this :f_regionRectangleFloatArray) 3))
        (set ((this :f_regionRectangleFloatArray) 10) ((this :f_regionRectangleFloatArray) 7))
        (:jm_position (this :f_glUtil) (this :f_regionRectangleVertexFloatBuffer) 0)
        (:jm_glVertexPointer _gl 3 (GL10/jstatic_GL_FLOAT) 0 (this :f_regionRectangleVertexFloatBuffer))
        (:jm_glEnableClientState _gl (GL10/jstatic_GL_VERTEX_ARRAY))
        (:jm_glEnable _gl (GL10/jstatic_GL_TEXTURE_2D))
        (:jm_glBindTexture _gl (GL10/jstatic_GL_TEXTURE_2D) ((this :f_openGLESImageProperties) :f_textureID))
        (:jm_glEnableClientState _gl (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
        (:jm_position (this :f_glUtil) (this :f_textureVertexFloatBuffer) 0)
        (:jm_glTexCoordPointer _gl 2 (GL10/jstatic_GL_FLOAT) 0 (this :f_textureVertexFloatBuffer))
        (:jm_glDrawArrays _gl (GL10/jstatic_GL_TRIANGLE_STRIP) 0 4)
        (:jm_glDisableClientState _gl (GL10/jstatic_GL_VERTEX_ARRAY))
        (:jm_glDisableClientState _gl (GL10/jstatic_GL_TEXTURE_COORD_ARRAY))
        (:jm_glDisable _gl (GL10/jstatic_GL_TEXTURE_2D))))

(set jproto (table/setproto @{:jm_initVertices jm_initVertices :jm_set jm_set :jm_drawRegion jm_drawRegion :jm_draw jm_draw} OpenGLESImage/jproto))


