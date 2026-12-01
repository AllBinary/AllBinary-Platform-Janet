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
(import ../../../../java/io/Closeable :as Closeable)
(import ../../../../java/io/DataInputStream :as DataInputStream)
(import ../../../../java/io/InputStream :as InputStream)
(import ../../../../java/io/OutputStream :as OutputStream)
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- AbDataOutputStream/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/logic/io/AbDataOutputStream" "jnew_1" args))
(defn- FileStreamFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/io/FileStreamFactory" "jm_getInstance" args))
(defn- StreamUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/io/StreamUtil" "jm_getInstance" args))
(defn- FileFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/FileFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- ChangedGameFeatureListener/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- MainFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/MainFeatureFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- NullCloseable/jstatic_NULL_CLOSEABLE [& args] (JR/call jfile "../../../../org/allbinary/logic/io/NullCloseable" "jstatic_NULL_CLOSEABLE" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "./OpenGLFeatureFactory" "jm_getInstance" args))

# Java class OpenGLConfiguration
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_read nil)
(var jm_write nil)
(var jm_init nil)
(var jm_update nil)
(var jm_setOpenGL nil)
(var jm_isOpenGL nil)
(var jm_setImageColor nil)
(var jm_getImageColor nil)
(var jm_setColor nil)
(var jm_getColor nil)
(var jm_setVersionSelector nil)
(var jm_getVersionSelector nil)
(var jm_setType nil)
(var jm_getType nil)
(var jm_toString nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "OpenGLConfiguration" :f_logUtil nil :f_FILE nil :f_commonStrings nil :f_tsUtil nil :f_opengl false :f_type nil :f_imageColor nil :f_color nil :f_versionSelector nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_FILE "OpenGLConfiguration.dat")
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    (put this :f_opengl false)
    (put this :f_type ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL_AS_GAME_THREAD))
    (put this :f_imageColor ((OpenGLFeatureFactory/jm_getInstance) :f_IMAGE_COLOR_DEPTH_4444))
    (put this :f_color ((OpenGLFeatureFactory/jm_getInstance) :f_IMAGE_COLOR_DEPTH_4444))
    (put this :f_versionSelector ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL_AUTO_SELECT))
        (try
            (do
            (if (:jm_isFile (FileFactory/jm_getInstance) (this :f_FILE))
                (do
                (:jm_read this))
                (do
                (:jm_write this))))
            ([_e] (do
            (:jm_put (this :f_logUtil) ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))
    
(set jm_read (fn jm_read [this]
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (var _fileInputStreamFactory (FileStreamFactory/jm_getInstance))
        (var _fileInputStream (:jm_getFileInputStreamInstance _fileInputStreamFactory ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (this :f_FILE)))
        (var _dataInputStream (DataInputStream/jnew_1 _fileInputStream))
        (var _openGLValue (:jm_readInt _dataInputStream))
        (if (= _openGLValue 0)
            (do
            (:jm_setOpenGL this false))
            (if (= _openGLValue 1)
            (do
            (:jm_setOpenGL this true))
            (do
            (error (JR/newException "Exception" "Invalid OpenGL Setting")))))
        (var _version (:jm_readUTF _dataInputStream))
        (if (= (:jm_compareTo (this :f_tsUtil) _version (JR/className (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT))) 0)
            (do
            (:jm_setVersionSelector this (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT)))
            (if (= (:jm_compareTo (this :f_tsUtil) _version (JR/className (_openGLFeatureFactory :f_OPENGL_MINIMUM))) 0)
            (do
            (:jm_setVersionSelector this (_openGLFeatureFactory :f_OPENGL_MINIMUM)))
            (do
            (error (JR/newException "Exception" (string "OpenGLConfiguration: Error reading version selector: " _version))))))
        (var _type (:jm_readUTF _dataInputStream))
        (if (= (:jm_compareTo (this :f_tsUtil) _type (JR/className (_openGLFeatureFactory :f_OPENGL_AS_GAME_THREAD))) 0)
            (do
            (:jm_setType this (_openGLFeatureFactory :f_OPENGL_AS_GAME_THREAD)))
            (if (= (:jm_compareTo (this :f_tsUtil) _type (JR/className (_openGLFeatureFactory :f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS))) 0)
            (do
            (:jm_setType this (_openGLFeatureFactory :f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)))
            (do
            (error (JR/newException "Exception" "OpenGLConfiguration: Error reading image color")))))
        (var _imageColor (:jm_readUTF _dataInputStream))
        (if (= (:jm_compareTo (this :f_tsUtil) _imageColor (JR/className (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444))) 0)
            (do
            (:jm_setImageColor this (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444)))
            (if (= (:jm_compareTo (this :f_tsUtil) _imageColor (JR/className (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444))) 0)
            (do
            (:jm_setImageColor this (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444)))
            (if (= (:jm_compareTo (this :f_tsUtil) _imageColor (JR/className (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444))) 0)
            (do
            (:jm_setImageColor this (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444)))
            (do
            (error (JR/newException "Exception" (string "OpenGLConfiguration: Error reading image color: " _imageColor)))))))
        (var _color (:jm_readUTF _dataInputStream))
        (if (= (:jm_compareTo (this :f_tsUtil) _color (JR/className (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_4444))) 0)
            (do
            (:jm_setColor this (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_4444)))
            (if (= (:jm_compareTo (this :f_tsUtil) _color (JR/className (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_565))) 0)
            (do
            (:jm_setColor this (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_565)))
            (if (= (:jm_compareTo (this :f_tsUtil) _color (JR/className (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_8888))) 0)
            (do
            (:jm_setColor this (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_8888)))
            (do
            (error (JR/newException "Exception" (string "OpenGLConfiguration: Error reading color: " _color)))))))
        (PreLogUtil/jm_put (string "Read Configuration: " (:jm_toString this)) this "read")))
    
(set jm_write (fn jm_write [this]
        (var _closeable (NullCloseable/jstatic_NULL_CLOSEABLE))
        (defer (do
            (:jm_close (StreamUtil/jm_getInstance) _closeable))
            (try
            (do
            (PreLogUtil/jm_put (string "Write Configuration: " (:jm_toString this)) this "write")
            (var _fileInputStreamFactory (FileStreamFactory/jm_getInstance))
            (var _fileOutputStream (:jm_getFileOutputStreamInstance _fileInputStreamFactory ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (this :f_FILE)))
            (var _dataOutputStream (AbDataOutputStream/jnew_1 _fileOutputStream))
            (set _closeable _dataOutputStream)
            (if (:jm_isOpenGL this)
                (do
                (:jm_writeInt _dataOutputStream 1))
                (do
                (:jm_writeInt _dataOutputStream 0)))
            (:jm_writeUTF _dataOutputStream (:jm_getName (:jm_getVersionSelector this)))
            (:jm_writeUTF _dataOutputStream (:jm_getName (:jm_getType this)))
            (:jm_writeUTF _dataOutputStream (:jm_getName (:jm_getImageColor this)))
            (:jm_writeUTF _dataOutputStream (:jm_getName (:jm_getColor this)))
            (:jm_flush _dataOutputStream))
            ([_e] (do
            (error _e)))))))
    
(set jm_init (fn jm_init [this]
        (var _features (Features/jm_getInstance))
        (if (:jm_isChangedFeature (ChangedGameFeatureListener/jm_getInstance) ((MainFeatureFactory/jm_getInstance) :f_STATIC))
            (do
            (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
            (if (:jm_isOpenGL this)
                (do
                (if (or (or (:jm_isFeature _features (_openGLFeatureFactory :f_OPENGL_2D)) (:jm_isFeature _features (_openGLFeatureFactory :f_OPENGL_3D))) (:jm_isFeature _features (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)))
                    (do
                    (if (not (:jm_isDefault _features ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL)))
                        (do
                        (:jm_putF (this :f_logUtil) "Turning on OpenGL as Default" this ((this :f_commonStrings) :f_INIT))
                        (:jm_addDefault _features ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
                        (:jm_putF (this :f_logUtil) (string "Using OpenGL Type Feature: " (JR/str (:jm_getType this))) this ((this :f_commonStrings) :f_INIT))
                        (:jm_addDefault _features (:jm_getType this))
                        (:jm_putF (this :f_logUtil) (string "Using OpenGL ImageColor Feature: " (JR/str (:jm_getImageColor this))) this ((this :f_commonStrings) :f_INIT))
                        (:jm_addDefault _features (:jm_getImageColor this))
                        (:jm_putF (this :f_logUtil) (string "Using OpenGL Color Feature: " (JR/str (:jm_getColor this))) this ((this :f_commonStrings) :f_INIT))
                        (:jm_addDefault _features (:jm_getColor this))
                        (:jm_putF (this :f_logUtil) (string "Using OpenGL Version Selector Feature: " (JR/str (:jm_getVersionSelector this))) this ((this :f_commonStrings) :f_INIT))
                        (:jm_addDefault _features (:jm_getVersionSelector this)))))
                    (do
                    (:jm_putF (this :f_logUtil) "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)" this ((this :f_commonStrings) :f_INIT)))))
                (do
                (:jm_putF (this :f_logUtil) "OpenGL is Off" this ((this :f_commonStrings) :f_INIT)))))
            (do
            (if (and (:jm_isOpenGL this) (not (:jm_isDefault _features ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))))
                (do
                (PreLogUtil/jm_put "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)" this ((this :f_commonStrings) :f_INIT))))))
        (PreLogUtil/jm_put (:jm_toString this) this ((this :f_commonStrings) :f_INIT))))
    
(set jm_update (fn jm_update [this _gameFeature _colorLocked]
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (var _modified false)
        (if (= _gameFeature (_openGLFeatureFactory :f_OPENGL))
            (do
            (if (:jm_isFeature _features _gameFeature)
                (do
                (if (not (:jm_isOpenGL this))
                    (do
                    (:jm_setOpenGL this true)
                    (set _modified true))))
                (do
                (if (:jm_isOpenGL this)
                    (do
                    (:jm_setOpenGL this false)
                    (set _modified true)))))))
        (if (or (= _gameFeature (_openGLFeatureFactory :f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) (= _gameFeature (_openGLFeatureFactory :f_OPENGL_AS_GAME_THREAD)))
            (do
            (if (:jm_isFeature _features _gameFeature)
                (do
                (if (not= _gameFeature (:jm_getType this))
                    (do
                    (:jm_setType this _gameFeature)
                    (set _modified true)))))))
        (if (or (or (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444)) (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_565))) (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_8888)))
            (do
            (if (:jm_isFeature _features _gameFeature)
                (do
                (if (not= (:jm_getImageColor this) _gameFeature)
                    (do
                    (:jm_setImageColor this _gameFeature)
                    (if _colorLocked
                        (do
                        (if (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444))
                            (do
                            (:jm_setColor this (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_4444)))
                            (if (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_565))
                            (do
                            (:jm_setColor this (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_565)))
                            (if (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_8888))
                            (do
                            (:jm_setColor this (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_8888))))))))
                    (set _modified true)))))))
        (if (or (or (= _gameFeature (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_4444)) (= _gameFeature (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_565))) (= _gameFeature (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_8888)))
            (do
            (if (:jm_isFeature _features _gameFeature)
                (do
                (if (not= (:jm_getColor this) _gameFeature)
                    (do
                    (:jm_setColor this _gameFeature)
                    (set _modified true)))))))
        (if (or (= _gameFeature (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT)) (= _gameFeature (_openGLFeatureFactory :f_OPENGL_MINIMUM)))
            (do
            (if (:jm_isFeature _features _gameFeature)
                (do
                (:jm_setVersionSelector this _gameFeature)))
            (set _modified true)))
        (if _modified
            (do
            (:jm_write this)))))
    
(set jm_setOpenGL (fn jm_setOpenGL [this _opengl]
        (set (this :f_opengl) _opengl)))
    
(set jm_isOpenGL (fn jm_isOpenGL [this]
    (label jreturn
        (return jreturn (this :f_opengl)))))
    
(set jm_setImageColor (fn jm_setImageColor [this _imageColor]
        (set (this :f_imageColor) _imageColor)))
    
(set jm_getImageColor (fn jm_getImageColor [this]
    (label jreturn
        (return jreturn (this :f_imageColor)))))
    
(set jm_setColor (fn jm_setColor [this _color]
        (set (this :f_color) _color)))
    
(set jm_getColor (fn jm_getColor [this]
    (label jreturn
        (return jreturn (this :f_color)))))
    
(set jm_setVersionSelector (fn jm_setVersionSelector [this _versionSelector]
        (set (this :f_versionSelector) _versionSelector)))
    
(set jm_getVersionSelector (fn jm_getVersionSelector [this]
    (label jreturn
        (return jreturn (this :f_versionSelector)))))
    
(set jm_setType (fn jm_setType [this _type]
        (set (this :f_type) _type)))
    
(set jm_getType (fn jm_getType [this]
    (label jreturn
        (return jreturn (this :f_type)))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (var _stringUtil (StringUtil/jm_getInstance))
        (:jm_append _stringBuffer " isOpenGL: ")
        (:jm_appendboolean _stringBuffer (:jm_isOpenGL this))
        (:jm_append _stringBuffer " VersionSelector: ")
        (:jm_append _stringBuffer (:jm_toString_1 _stringUtil (:jm_getVersionSelector this)))
        (:jm_append _stringBuffer " Type: ")
        (:jm_append _stringBuffer (:jm_toString_1 _stringUtil (:jm_getType this)))
        (:jm_append _stringBuffer " Image Color: ")
        (:jm_append _stringBuffer (:jm_toString_1 _stringUtil (:jm_getImageColor this)))
        (:jm_append _stringBuffer " Color: ")
        (:jm_append _stringBuffer (:jm_toString_1 _stringUtil (:jm_getColor this)))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto @{:jm_read jm_read :jm_write jm_write :jm_init jm_init :jm_update jm_update :jm_setOpenGL jm_setOpenGL :jm_isOpenGL jm_isOpenGL :jm_setImageColor jm_setImageColor :jm_getImageColor jm_getImageColor :jm_setColor jm_setColor :jm_getColor jm_getColor :jm_setVersionSelector jm_setVersionSelector :jm_getVersionSelector jm_getVersionSelector :jm_setType jm_setType :jm_getType jm_getType :jm_toString jm_toString})


