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
(import ../../../java/lang/Math :as Math)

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
    (var this (JR/constructorTable @{:jclass "GLUtil" :jname "org.allbinary.opengles.GLUtil" :f_BYTES_PER_FLOAT 0 :f_NULL_FLOAT_BUFFER nil} jproto))
    (put this :f_BYTES_PER_FLOAT 4)
    (put this :f_NULL_FLOAT_BUFFER (JR/invoke (ByteBuffer/jm_allocateDirect 0) :jm_asFloatBuffer))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_makeFloatBuffer3 (fn jm_makeFloatBuffer3 [this _p_a _p_b _p_c]
        (var _b (ByteBuffer/jm_allocateDirect (JR/i32 (* 3 (this :f_BYTES_PER_FLOAT)))))
        (JR/invoke _b :jm_order (ByteOrder/jm_nativeOrder))
        (var _buffer (JR/invoke _b :jm_asFloatBuffer))
        (JR/invoke _buffer :jm_put _p_a)
        (JR/invoke _buffer :jm_put _p_b)
        (JR/invoke _buffer :jm_put _p_c)
        (JR/invoke this :jm_position _buffer 0)
        _buffer))
    
(set jm_makeFloatBuffer4 (fn jm_makeFloatBuffer4 [this _p_a _p_b _p_c _p_d]
        (var _b (ByteBuffer/jm_allocateDirect (JR/i32 (* 4 (this :f_BYTES_PER_FLOAT)))))
        (JR/invoke _b :jm_order (ByteOrder/jm_nativeOrder))
        (var _buffer (JR/invoke _b :jm_asFloatBuffer))
        (JR/invoke _buffer :jm_put _p_a)
        (JR/invoke _buffer :jm_put _p_b)
        (JR/invoke _buffer :jm_put _p_c)
        (JR/invoke _buffer :jm_put _p_d)
        (JR/invoke this :jm_position _buffer 0)
        _buffer))
    
(set jm_makeFloatBuffer (fn jm_makeFloatBuffer [this _byteBuffer]
        (var _b (ByteBuffer/jm_allocateDirect (JR/i32 (* (JR/invoke _byteBuffer :jm_limit) (this :f_BYTES_PER_FLOAT)))))
        (JR/invoke _b :jm_order (ByteOrder/jm_nativeOrder))
        (var _buffer (JR/invoke _b :jm_asFloatBuffer))
        (var _unsigned 0)
        (var _v 0.0)
        (do
            (while (JR/invoke _byteBuffer :jm_hasRemaining)
                (do
            (set _unsigned (JR/bitAnd (JR/invoke _byteBuffer :jm_get) 0xFF))
            (set _v (/ _unsigned 255))
            (JR/invoke _buffer :jm_put _v))))
        (JR/invoke this :jm_position _buffer 0)
        _buffer))
    
(set jm_position (fn jm_position [this _buffer _newPosition]
        (JR/invoke _buffer :jm_position _newPosition)))
    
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

(set jproto @{:java-type "GLUtil" :java-interfaces [] :jm_makeFloatBuffer3 jm_makeFloatBuffer3 :jm_makeFloatBuffer3_3 jm_makeFloatBuffer3 :jm_makeFloatBuffer4 jm_makeFloatBuffer4 :jm_makeFloatBuffer4_4 jm_makeFloatBuffer4 :jm_makeFloatBuffer jm_makeFloatBuffer :types_jm_makeFloatBuffer_1 ["Any" "ByteBuffer" ]  :jm_makeFloatBuffer_1 jm_makeFloatBuffer :jm_position jm_position :types_jm_position_2 ["Any" "Buffer" "INT" ]  :jm_position_2 jm_position :jm_rotateUVs jm_rotateUVs :jm_rotateUVs_4 jm_rotateUVs})


