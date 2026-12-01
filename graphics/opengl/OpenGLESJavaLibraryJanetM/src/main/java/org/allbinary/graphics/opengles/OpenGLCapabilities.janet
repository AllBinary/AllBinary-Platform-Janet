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
# package org.allbinary.graphics.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GL10/jstatic_GL_VERSION [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_VERSION" args))
(defn- GL10/jstatic_GL_RENDERER [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_RENDERER" args))
(defn- GL10/jstatic_GL_VENDOR [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_VENDOR" args))
(defn- GL10/jstatic_GL_EXTENSIONS [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_EXTENSIONS" args))
(defn- GL10/jstatic_GL_MAX_TEXTURE_SIZE [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_MAX_TEXTURE_SIZE" args))
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- OpenGLESGL10ImageFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLESGL10ImageFactory" "jnew_0" args))
(defn- OpenGLESGL11VBOImageFactory/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLESGL11VBOImageFactory" "jnew_0" args))
(defn- OpenGLImageSpecificFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLImageSpecificFactory" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- Tokenizer/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/tokens/Tokenizer" "jnew_1" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- PreLogUtil/jm_putOE [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_putOE" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "./OpenGLFeatureFactory" "jm_getInstance" args))
(defn- GL10/jstatic_GL_VERSION [& args] (JR/call jfile "./GL10" "jstatic_GL_VERSION" args))
(defn- GL10/jstatic_GL_RENDERER [& args] (JR/call jfile "./GL10" "jstatic_GL_RENDERER" args))
(defn- GL10/jstatic_GL_VENDOR [& args] (JR/call jfile "./GL10" "jstatic_GL_VENDOR" args))
(defn- GL10/jstatic_GL_EXTENSIONS [& args] (JR/call jfile "./GL10" "jstatic_GL_EXTENSIONS" args))
(defn- GL10/jstatic_GL_MAX_TEXTURE_SIZE [& args] (JR/call jfile "./GL10" "jstatic_GL_MAX_TEXTURE_SIZE" args))

# Java class OpenGLCapabilities
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_isInitialized nil)
(var jm_requireInitialization nil)
(var jm_initCapabilities nil)
(var jm_isExtension nil)
(var jm_isGlExtensionDrawTexture nil)
(var jm_isGlExtensionGPUShader100 nil)
(var jm_isGlExtensionGPUShader4 nil)
(var jm_getGlVersion nil)
(var jm_getGlVersionString nil)
(var jm_getGlShaderVersion nil)
(var jm_isGlThreedDrawTexture nil)
(var jm_getGlRenderer nil)
(var jm_isVertexBufferObjectSupport nil)
(var jm_isTextureSizeValid nil)
(var jm_toString nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "OpenGLCapabilities" :f_logUtil nil :f_CUSTOM_GL_SURFACE_VIEW false :f_stringUtil nil :f_initialized false :f_glVersionString nil :f_glShaderVersionString nil :f_shaderVersion 0 :f_glRenderer nil :f_glVendor nil :f_glExtensions nil :f_possiblyAccelerated false :f_acceleratedString nil :f_maxTextureSize 0 :f_VERSION_1_0 nil :f_VERSION_1_1 nil :f_VERSION_2_0 nil :f_VERSION_3_0 nil :f_VERSION_3_1 nil :f_VERSION_3_2 nil :f_VERSION_HIGHER_THAN_EXISTS nil :f_VERSION_UNK nil :f_GL_EXT_GPU_SHADER_100 nil :f_GL_EXT_GPU_SHADER4 nil :f_glVersion nil :f_glInstanceVersion nil :f_glExtensionDrawTexture false :f_glThreedDrawTexture false :f_glExtensionGPUShader4 false :f_glExtensionGPUShader100 false :f_vertexBufferObjectSupport false} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_CUSTOM_GL_SURFACE_VIEW true)
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_initialized false)
    (put this :f_glVersionString ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_glShaderVersionString ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_shaderVersion 0)
    (put this :f_glRenderer ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_glVendor ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_glExtensions ((this :f_stringUtil) :f_EMPTY_STRING))
    
    (put this :f_acceleratedString ((this :f_stringUtil) :f_EMPTY_STRING))
    (put this :f_maxTextureSize 64)
    (put this :f_VERSION_1_0 "1.0")
    (put this :f_VERSION_1_1 "1.1")
    (put this :f_VERSION_2_0 "2.0")
    (put this :f_VERSION_3_0 "3.0")
    (put this :f_VERSION_3_1 "3.1")
    (put this :f_VERSION_3_2 "3.2")
    (put this :f_VERSION_HIGHER_THAN_EXISTS "999.999")
    (put this :f_VERSION_UNK "Unk")
    (put this :f_GL_EXT_GPU_SHADER_100 "GL_ARB_shading_language_100")
    (put this :f_GL_EXT_GPU_SHADER4 "GL_EXT_gpu_shader4")
    (put this :f_glVersion (this :f_glVersionString))
    (put this :f_glInstanceVersion (this :f_VERSION_UNK))
    
    
    
    
    
    this))
    
(set jm_isInitialized (fn jm_isInitialized [this]
    (label jreturn
        (return jreturn (this :f_initialized)))))
    
(set jm_requireInitialization (fn jm_requireInitialization [this]
    nil))
    
(set jm_initCapabilities (fn jm_initCapabilities [this _gl]
        (var _METHOD_NAME "initGLCapabilities")
        (try
            (do
            (var _features (Features/jm_getInstance))
            (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
            (var _openGLImageSpecificFactory (OpenGLImageSpecificFactory/jm_getInstance))
            (var _stringBuffer (StringMaker/jnew_0))
            (set (this :f_glVersionString) (:jm_glGetString _gl (GL10/jstatic_GL_VERSION)))
            (var _GL_SHADING_LANGUAGE_VERSION 0x8b8c)
            (set (this :f_glShaderVersionString) (:jm_glGetString _gl _GL_SHADING_LANGUAGE_VERSION))
            (if (nil? (this :f_glShaderVersionString))
                (do
                (set (this :f_glShaderVersionString) ((this :f_stringUtil) :f_EMPTY_STRING))))
            (try
                (do
                (if (and (not (nil? (this :f_glShaderVersionString))) (>= (JR/indexOf (this :f_glShaderVersionString) (get "." 0)) 0))
                    (do
                    (var _startIndex (JR/lastIndexOf (this :f_glShaderVersionString) (get " " 0)))
                    (if (>= _startIndex 0)
                        (do
                        (set (this :f_glShaderVersionString) (JR/substring (this :f_glShaderVersionString) (JR/i32 (+ _startIndex 1))))))
                    (set (this :f_shaderVersion) (Integer/jm_parseInt (JR/replace (this :f_glShaderVersionString) ((CommonSeps/jm_getInstance) :f_PERIOD) ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))))))
                ([_e] (do
                (var _commonStrings (CommonStrings/jm_getInstance))
                (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this _METHOD_NAME _e))))
            (set (this :f_glRenderer) (:jm_glGetString _gl (GL10/jstatic_GL_RENDERER)))
            (set (this :f_glVendor) (:jm_glGetString _gl (GL10/jstatic_GL_VENDOR)))
            (set (this :f_glExtensions) (:jm_glGetString _gl (GL10/jstatic_GL_EXTENSIONS)))
            (if (>= (JR/indexOf (this :f_glExtensions) (this :f_GL_EXT_GPU_SHADER_100)) 0)
                (do
                (set (this :f_glExtensionGPUShader100) true))
                (do
                (set (this :f_glExtensionGPUShader100) false)))
            (if (>= (JR/indexOf (this :f_glExtensions) (this :f_GL_EXT_GPU_SHADER4)) 0)
                (do
                (set (this :f_glExtensionGPUShader4) true))
                (do
                (set (this :f_glExtensionGPUShader4) false)))
            (if (nil? (this :f_glRenderer))
                (do
                (set (this :f_glRenderer) ((this :f_stringUtil) :f_EMPTY_STRING))))
            (if (>= (JR/indexOf (JR/toLowerCase (this :f_glRenderer)) "pixelflinger") 0)
                (do
                (set (this :f_acceleratedString) (string "Probably Not for " (this :f_glRenderer)))
                (set (this :f_possiblyAccelerated) false))
                (do
                (set (this :f_acceleratedString) (string "Probably for " (this :f_glRenderer)))
                (set (this :f_possiblyAccelerated) true)))
            (set (this :f_glExtensionDrawTexture) false)
            (if (nil? (this :f_glVersionString))
                (do
                (set (this :f_glVersionString) ((this :f_stringUtil) :f_EMPTY_STRING))
                (set (this :f_glVersion) (this :f_VERSION_UNK)))
                (if (>= (JR/indexOf (this :f_glVersionString) " 1.0") 0)
                (do
                (set (this :f_glVersion) (this :f_VERSION_1_0)))
                (if (>= (JR/indexOf (this :f_glVersionString) " 1.1") 0)
                (do
                (set (this :f_glVersion) (this :f_VERSION_1_1)))
                (do
                (set (this :f_glVersion) (this :f_VERSION_UNK))))))
            (if (= (JR/className _gl) "GL11")
                (do
                (set (this :f_glInstanceVersion) (this :f_VERSION_1_1)))
                (if (= (JR/className _gl) "GL10")
                (do
                (set (this :f_glInstanceVersion) (this :f_VERSION_1_0)))))
            (if (nil? (this :f_glVendor))
                (do
                (set (this :f_glVendor) ((this :f_stringUtil) :f_EMPTY_STRING))))
            (if (nil? (this :f_glExtensions))
                (do
                (set (this :f_glExtensions) ((this :f_stringUtil) :f_EMPTY_STRING))))
            (if (this :f_possiblyAccelerated)
                (do
                (PreLogUtil/jm_put (:jm_toString (:jm_appendboolean (:jm_append (:jm_appendboolean (:jm_append (StringMaker/jnew_0) "VBO:?") (= (this :f_glInstanceVersion) (this :f_VERSION_1_1))) "||") (:jm_isExtension this (_openGLFeatureFactory :f_OPENGL_VERTEX_BUFFER_OBJECT)))) this _METHOD_NAME)
                (if (or (= (this :f_glInstanceVersion) (this :f_VERSION_1_1)) (:jm_isExtension this (_openGLFeatureFactory :f_OPENGL_VERTEX_BUFFER_OBJECT)))
                    (do
                    (if (AndroidUtil/jm_isAndroid)
                        (do
                        (PreLogUtil/jm_put "VBO implementation was detected, but disabled by default for Android" this _METHOD_NAME))
                        (do
                        (PreLogUtil/jm_put "VBO implementation was detected, but disabled for now" this _METHOD_NAME)))))))
            (var _stringUtil (StringUtil/jm_getInstance))
            (if (:jm_isDefault _features (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT))
                (do
                (if (this :f_vertexBufferObjectSupport)
                    (do
                    (:jm_setImageFactory _openGLImageSpecificFactory (OpenGLESGL11VBOImageFactory/jnew_0)))
                    (do
                    (:jm_append _stringBuffer "OpenGL is on but ")
                    (:jm_append _stringBuffer (:jm_toString_1 _stringUtil (_openGLFeatureFactory :f_OPENGL_DRAW_TEXTURE)))
                    (:jm_append _stringBuffer " was not available")
                    (PreLogUtil/jm_put (:jm_toString _stringBuffer) this _METHOD_NAME)
                    (:jm_setImageFactory _openGLImageSpecificFactory (OpenGLESGL10ImageFactory/jnew_0)))))
                (do
                (:jm_append _stringBuffer (:jm_toString_1 _stringUtil (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT)))
                (:jm_append _stringBuffer " is not on")
                (PreLogUtil/jm_put (:jm_toString _stringBuffer) this _METHOD_NAME)
                (:jm_setImageFactory _openGLImageSpecificFactory (OpenGLESGL10ImageFactory/jnew_0))))
            (var _maxTextureSizeArray (array/new-filled 1 0))
            (:jm_glGetIntegerv _gl (GL10/jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSizeArray 0)
            (set (this :f_maxTextureSize) (_maxTextureSizeArray 0))
            (set (this :f_initialized) true))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this _METHOD_NAME _e))))))
    
(set jm_isExtension (fn jm_isExtension [this _gameFeature]
    (label jreturn
        (var _index (JR/indexOf (this :f_glExtensions) (:jm_getName _gameFeature)))
        (if (>= _index 0)
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_isGlExtensionDrawTexture (fn jm_isGlExtensionDrawTexture [this]
    (label jreturn
        (:jm_requireInitialization this)
        (return jreturn (this :f_glExtensionDrawTexture)))))
    
(set jm_isGlExtensionGPUShader100 (fn jm_isGlExtensionGPUShader100 [this]
    (label jreturn
        (return jreturn (this :f_glExtensionGPUShader100)))))
    
(set jm_isGlExtensionGPUShader4 (fn jm_isGlExtensionGPUShader4 [this]
    (label jreturn
        (:jm_requireInitialization this)
        (return jreturn (this :f_glExtensionGPUShader4)))))
    
(set jm_getGlVersion (fn jm_getGlVersion [this]
    (label jreturn
        (:jm_requireInitialization this)
        (return jreturn (this :f_glVersion)))))
    
(set jm_getGlVersionString (fn jm_getGlVersionString [this]
    (label jreturn
        (:jm_requireInitialization this)
        (return jreturn (this :f_glVersionString)))))
    
(set jm_getGlShaderVersion (fn jm_getGlShaderVersion [this]
    (label jreturn
        (:jm_requireInitialization this)
        (return jreturn (this :f_glShaderVersionString)))))
    
(set jm_isGlThreedDrawTexture (fn jm_isGlThreedDrawTexture [this]
    (label jreturn
        (:jm_requireInitialization this)
        (return jreturn (this :f_glThreedDrawTexture)))))
    
(set jm_getGlRenderer (fn jm_getGlRenderer [this]
    (label jreturn
        (:jm_requireInitialization this)
        (return jreturn (this :f_glRenderer)))))
    
(set jm_isVertexBufferObjectSupport (fn jm_isVertexBufferObjectSupport [this]
    (label jreturn
        (:jm_requireInitialization this)
        (return jreturn (this :f_vertexBufferObjectSupport)))))
    
(set jm_isTextureSizeValid (fn jm_isTextureSizeValid [this _widthAndHeight]
    (label jreturn
        (:jm_requireInitialization this)
        (if (>= (this :f_maxTextureSize) _widthAndHeight)
            (do
            (return jreturn true)))
        (return jreturn false))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "GL_VERSION: ")
        (:jm_append _stringBuffer (this :f_glVersionString))
        (:jm_append _stringBuffer " GL_SHADING_LANGUAGE_VERSION: ")
        (:jm_append _stringBuffer (this :f_glShaderVersionString))
        (:jm_append _stringBuffer " GL_RENDERER: ")
        (:jm_append _stringBuffer (this :f_glRenderer))
        (:jm_append _stringBuffer " GL_VENDOR: ")
        (:jm_append _stringBuffer (this :f_glVendor))
        (:jm_append _stringBuffer (_commonSeps :f_NEW_LINE))
        (:jm_append _stringBuffer " Is Accelerated: ")
        (:jm_append _stringBuffer (this :f_acceleratedString))
        (:jm_append _stringBuffer (_commonSeps :f_NEW_LINE))
        (:jm_append _stringBuffer " VBO Support: ")
        (:jm_appendboolean _stringBuffer (:jm_isVertexBufferObjectSupport this))
        (:jm_append _stringBuffer (_commonSeps :f_NEW_LINE))
        (:jm_append _stringBuffer " Max Texture Size: ")
        (:jm_appendint _stringBuffer (this :f_maxTextureSize))
        (:jm_append _stringBuffer (_commonSeps :f_NEW_LINE))
        (:jm_append _stringBuffer " GL_EXTENSIONS: ")
        (try
            (do
            (var _tokenizer (Tokenizer/jnew_1 (_commonSeps :f_SPACE)))
            (var _list (:jm_getTokensFromString _tokenizer (this :f_glExtensions) (BasicArrayListD/jnew_0)))
            (var _size (:jm_size _list))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (:jm_append _stringBuffer (_commonSeps :f_NEW_LINE))
                (:jm_append _stringBuffer (:jm_toString_1 (this :f_stringUtil) ((_list :f_objectArray) _index))))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (PreLogUtil/jm_putOE (_commonStrings :f_EXCEPTION) this (_commonStrings :f_TOSTRING) _e))))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto @{:jm_isInitialized jm_isInitialized :jm_requireInitialization jm_requireInitialization :jm_initCapabilities jm_initCapabilities :jm_isExtension jm_isExtension :jm_isGlExtensionDrawTexture jm_isGlExtensionDrawTexture :jm_isGlExtensionGPUShader100 jm_isGlExtensionGPUShader100 :jm_isGlExtensionGPUShader4 jm_isGlExtensionGPUShader4 :jm_getGlVersion jm_getGlVersion :jm_getGlVersionString jm_getGlVersionString :jm_getGlShaderVersion jm_getGlShaderVersion :jm_isGlThreedDrawTexture jm_isGlThreedDrawTexture :jm_getGlRenderer jm_getGlRenderer :jm_isVertexBufferObjectSupport jm_isVertexBufferObjectSupport :jm_isTextureSizeValid jm_isTextureSizeValid :jm_toString jm_toString})


