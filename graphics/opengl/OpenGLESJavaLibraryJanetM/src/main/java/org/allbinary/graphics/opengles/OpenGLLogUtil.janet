# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GL10/jstatic_GL_NO_ERROR [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_NO_ERROR" args))
(defn- GL10/jstatic_GL_MAX_TEXTURE_SIZE [& args] (JR/call jfile "../../../../javax/microedition/khronos/opengles/GL10" "jstatic_GL_MAX_TEXTURE_SIZE" args))
(defn- OpenGLStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))

# Java class OpenGLLogUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_logError_1 nil)
(var jm_logError_2 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLLogUtil" :jname "org.allbinary.graphics.opengles.OpenGLLogUtil" :f_MAX_TEXTURE nil :f_LOG_ERROR nil :f_IMAGE nil} jproto))
    (put this :f_MAX_TEXTURE " Max Texture Size: ")
    (put this :f_LOG_ERROR "logError")
    (put this :f_IMAGE " Image: ")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_logError_1 (fn jm_logError_1 [this _gl]
        (var _error (JR/invoke _gl :jm_glGetError))
        (if (not= _error (GL10/jstatic_GL_NO_ERROR))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append ((OpenGLStrings/jm_getInstance) :f_GL_ERROR_LABEL))
            (JR/invoke _stringBuffer :jm_appendint _error)
            (if (= _error 1281)
                (do
                (JR/invoke _stringBuffer :jm_append (this :f_MAX_TEXTURE))
                (var _maxTextureSize (JR/tagArray "I" (array/new-filled 1 0)))
                (JR/invoke _gl :jm_glGetIntegerv (GL10/jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSize 0)
                (JR/invoke _stringBuffer :jm_appendint (_maxTextureSize 0))))
            (if (= _error 1280)
                (do
                (PreLogUtil/jm_put (JR/invoke _stringBuffer :jm_toString) this ((OpenGLStrings/jm_getInstance) :f_SET)))
                (do
                (ForcedLogUtil/jm_log (JR/invoke _stringBuffer :jm_toString) this)))))))
    
(set jm_logError_2 (fn jm_logError_2 [this _gl _image]
        (var _error (JR/invoke _gl :jm_glGetError))
        (if (not= _error (GL10/jstatic_GL_NO_ERROR))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append ((OpenGLStrings/jm_getInstance) :f_GL_ERROR_LABEL))
            (JR/invoke _stringBuffer :jm_appendint _error)
            (if (= _error 1281)
                (do
                (JR/invoke _stringBuffer :jm_append (this :f_MAX_TEXTURE))
                (var _maxTextureSize (JR/tagArray "I" (array/new-filled 1 0)))
                (JR/invoke _gl :jm_glGetIntegerv (GL10/jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSize 0)
                (JR/invoke _stringBuffer :jm_appendint (_maxTextureSize 0))))
            (JR/invoke _stringBuffer :jm_append (this :f_IMAGE))
            (JR/invoke _stringBuffer :jm_append (JR/invoke _image :jm_toString))
            (PreLogUtil/jm_put (JR/invoke _stringBuffer :jm_toString) this (this :f_LOG_ERROR))))))

(set jproto @{:java-type "OpenGLLogUtil" :java-interfaces [] :jm_logError_1 jm_logError_1 :types_jm_logError_1 ["Any" "GL10" ]  :jm_logError_2 jm_logError_2 :types_jm_logError_2 ["Any" "GL10" "Image" ] })


