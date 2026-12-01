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
# package org.allbinary.opengles

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/nio/Buffer :as Buffer)
(import ../../../java/nio/ByteBuffer :as ByteBuffer)
(import ../../../java/nio/ByteOrder :as ByteOrder)
(import ../../../java/nio/FloatBuffer :as FloatBuffer)

# Java class GLUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_makeFloatBuffer3 nil)
(var jm_makeFloatBuffer4 nil)
(var jm_makeFloatBuffer nil)
(var jm_position nil)
(var jm_rotateUVs nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GLUtil" :f_BYTES_PER_FLOAT 0 :f_NULL_FLOAT_BUFFER nil} jproto))
    (put this :f_BYTES_PER_FLOAT 4)
    (put this :f_NULL_FLOAT_BUFFER (JR/className (ByteBuffer/jm_allocateDirect 0)))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_makeFloatBuffer3 (fn jm_makeFloatBuffer3 [this _p_a _p_b _p_c]
    (label jreturn
        (var _b (ByteBuffer/jm_allocateDirect (JR/i32 (* 3 (this :f_BYTES_PER_FLOAT)))))
        (:jm_order _b (ByteOrder/jm_nativeOrder))
        (var _buffer (:jm_asFloatBuffer _b))
        (:jm_put _buffer _p_a)
        (:jm_put _buffer _p_b)
        (:jm_put _buffer _p_c)
        (:jm_position this _buffer 0)
        (return jreturn _buffer))))
    
(set jm_makeFloatBuffer4 (fn jm_makeFloatBuffer4 [this _p_a _p_b _p_c _p_d]
    (label jreturn
        (var _b (ByteBuffer/jm_allocateDirect (JR/i32 (* 4 (this :f_BYTES_PER_FLOAT)))))
        (:jm_order _b (ByteOrder/jm_nativeOrder))
        (var _buffer (:jm_asFloatBuffer _b))
        (:jm_put _buffer _p_a)
        (:jm_put _buffer _p_b)
        (:jm_put _buffer _p_c)
        (:jm_put _buffer _p_d)
        (:jm_position this _buffer 0)
        (return jreturn _buffer))))
    
(set jm_makeFloatBuffer (fn jm_makeFloatBuffer [this _byteBuffer]
    (label jreturn
        (var _b (ByteBuffer/jm_allocateDirect (JR/i32 (* (:jm_limit _byteBuffer) (this :f_BYTES_PER_FLOAT)))))
        (:jm_order _b (ByteOrder/jm_nativeOrder))
        (var _buffer (:jm_asFloatBuffer _b))
        (var _unsigned 0)
        (var _v 0.0)
        (do
            (while (:jm_hasRemaining _byteBuffer)
                (do
            (set _unsigned (band (:jm_get _byteBuffer) 0xFF))
            (set _v (/ _unsigned 255))
            (:jm_put _buffer _v))))
        (:jm_position this _buffer 0)
        (return jreturn _buffer))))
    
(set jm_position (fn jm_position [this _buffer _newPosition]
    (label jreturn
        (return jreturn (:jm_position _buffer _newPosition)))))
    
(set jm_rotateUVs (fn jm_rotateUVs [this _uvs _angleDegrees _pivotU _pivotV]
        (var _angleRad (* _angleDegrees (/ math/pi 180)))
        (var _cosA (math/cos _angleRad))
        (var _sinA (math/sin _angleRad))
        (do
            (var _i 0)
            (while (< _i (length _uvs))
                (do
            (var _u (_uvs _i))
            (var _v (_uvs (JR/i32 (+ _i 1))))
            (var _du (- _u _pivotU))
            (var _dv (- _v _pivotV))
            (var _ru (+ (- (* _du _cosA) (* _dv _sinA)) _pivotU))
            (var _rv (+ (+ (* _du _sinA) (* _dv _cosA)) _pivotV))
            (set (_uvs _i) _ru)
            (set (_uvs (JR/i32 (+ _i 1))) _rv))
                (do (set _i (JR/i32 (+ _i 2))))))))

(set jproto @{:jm_makeFloatBuffer3 jm_makeFloatBuffer3 :jm_makeFloatBuffer4 jm_makeFloatBuffer4 :jm_makeFloatBuffer jm_makeFloatBuffer :jm_position jm_position :jm_rotateUVs jm_rotateUVs})


