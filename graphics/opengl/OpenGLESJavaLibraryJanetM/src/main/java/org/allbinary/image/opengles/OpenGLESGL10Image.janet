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
(defn- GL10/jstatic_GL_FLOAT [& args] (JR/call jfile "./GL10" "jstatic_GL_FLOAT" args))
(defn- GL10/jstatic_GL_TRIANGLE_STRIP [& args] (JR/call jfile "./GL10" "jstatic_GL_TRIANGLE_STRIP" args))
(defn- GL10/jstatic_GL_VERTEX_ARRAY [& args] (JR/call jfile "./GL10" "jstatic_GL_VERTEX_ARRAY" args))
(defn- GL10/jstatic_GL_TEXTURE_COORD_ARRAY [& args] (JR/call jfile "./GL10" "jstatic_GL_TEXTURE_COORD_ARRAY" args))
(defn- GL10/jstatic_GL_TEXTURE_2D [& args] (JR/call jfile "./GL10" "jstatic_GL_TEXTURE_2D" args))

# Java class OpenGLESGL10Image
(var jproto nil)
(var jnew_3 nil)
(var jm_initVertices nil)
(var jm_set nil)
(var jm_drawRegion nil)
(var jm_draw nil)

    
(set jnew_3 (fn jnew_3 [_image _bitmapFactory _textureFactory]
    (var this (table/setproto @{:jclass "OpenGLESGL10Image" :f_textureVertexFloatBuffer nil :f_realOpenGLESImageDraw nil :f_openGLESImageDraw nil} jproto))
    (put this :f_textureVertexFloatBuffer (JR/className (JR/className (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/i32 (* 4 4)) 2))))))
    (put this :f_realOpenGLESImageDraw (OpenGLESImageDraw/jnew_0))
    (put this :f_openGLESImageDraw (OpenGLESImageDraw/jm_getInstance))
        (JR/superInit this (OpenGLESImage/jnew_3 _image _bitmapFactory _textureFactory))
        (:jm_initVertices this)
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
            (set (this :f_openGLESImageDraw) (this :f_realOpenGLESImageDraw))
            (:jm_logError (OpenGLLogUtil/jm_getInstance) _gl10 this)))))
    
(set jm_drawRegion (fn jm_drawRegion [this _gl _viewHeight _x_src _y_src _width _height _x _y _z]
        (:jm_drawRegion (this :f_openGLESImageDraw) _gl _viewHeight _x_src _y_src _width _height _x _y _z)))
    
(set jm_draw (fn jm_draw [this _gl _x _y _z]
        (:jm_draw (this :f_openGLESImageDraw) _gl _x _y _z)))

(set jproto (table/setproto @{:jm_initVertices jm_initVertices :jm_set jm_set :jm_drawRegion jm_drawRegion :jm_draw jm_draw} OpenGLESImage/jproto))


