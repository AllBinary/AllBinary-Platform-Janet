# Generated Code Do Not Modify
# package org.platform.opengl

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/nio/ByteBuffer :as ByteBuffer)

# Java class OpenGLGLUUtils
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_makeByteBuffer nil)
(var jm_texImage2D_8 nil)
(var jm_texImage2D_8 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLGLUUtils" :jname "org.platform.opengl.OpenGLGLUUtils"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_makeByteBuffer (fn jm_makeByteBuffer [this _bmp _flip]
        (error (JR/newException "RuntimeException"))))
    
(set jm_texImage2D_8 (JR/overload jm_texImage2D_8 ["Any" "GL10" "String" "INT" "INT" "BOOLEAN" "OpenGLESImage" "INT" "BOOLEAN" ] (fn  [this _gl _glVersion _target _level _generateMipMap _openGLESImage _border _flip]
        (error (JR/newException "RuntimeException")))))
    
(set jm_texImage2D_8 (JR/overload jm_texImage2D_8 ["Any" "GL10" "String" "INT" "INT" "BOOLEAN" "OpenGLBitmap" "INT" "BOOLEAN" ] (fn  [this _gl _glVersion _target _level _generateMipMap _bitmap _border _flip]
        (error (JR/newException "RuntimeException")))))

(set jproto @{:java-type "OpenGLGLUUtils" :java-interfaces [] :jm_makeByteBuffer jm_makeByteBuffer :types_jm_makeByteBuffer_2 ["Any" "OpenGLBitmap" "BOOLEAN" ]  :jm_makeByteBuffer_2 jm_makeByteBuffer :jm_texImage2D_8 jm_texImage2D_8 :jm_texImage2D_8 jm_texImage2D_8})


