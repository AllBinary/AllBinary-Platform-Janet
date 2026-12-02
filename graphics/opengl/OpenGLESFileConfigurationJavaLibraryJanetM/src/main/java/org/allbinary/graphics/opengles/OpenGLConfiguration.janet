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
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLConfiguration" :jname "org.allbinary.graphics.opengles.OpenGLConfiguration" :f_logUtil nil :f_FILE nil :f_commonStrings nil :f_tsUtil nil :f_opengl false :f_type nil :f_imageColor nil :f_color nil :f_versionSelector nil} jproto))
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
            (if (JR/invoke (FileFactory/jm_getInstance) :jm_isFile (this :f_FILE))
                (do
                (JR/invoke this :jm_read))
                (do
                (JR/invoke this :jm_write))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))
    
(set jm_read (fn jm_read [this]
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (var _fileInputStreamFactory (FileStreamFactory/jm_getInstance))
        (var _fileInputStream (JR/invoke _fileInputStreamFactory :jm_getFileInputStreamInstance ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (this :f_FILE)))
        (var _dataInputStream (DataInputStream/jnew_1 _fileInputStream))
        (var _openGLValue (JR/invoke _dataInputStream :jm_readInt))
        (if (= _openGLValue 0)
            (do
            (JR/invoke this :jm_setOpenGL false))
            (if (= _openGLValue 1)
            (do
            (JR/invoke this :jm_setOpenGL true))
            (do
            (error (JR/newException "Exception" "Invalid OpenGL Setting")))))
        (var _version (JR/invoke _dataInputStream :jm_readUTF))
        (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _version (JR/invoke (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setVersionSelector (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT)))
            (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _version (JR/invoke (_openGLFeatureFactory :f_OPENGL_MINIMUM) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setVersionSelector (_openGLFeatureFactory :f_OPENGL_MINIMUM)))
            (do
            (error (JR/newException "Exception" (string "OpenGLConfiguration: Error reading version selector: " _version))))))
        (var _type (JR/invoke _dataInputStream :jm_readUTF))
        (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _type (JR/invoke (_openGLFeatureFactory :f_OPENGL_AS_GAME_THREAD) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setType (_openGLFeatureFactory :f_OPENGL_AS_GAME_THREAD)))
            (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _type (JR/invoke (_openGLFeatureFactory :f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setType (_openGLFeatureFactory :f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)))
            (do
            (error (JR/newException "Exception" "OpenGLConfiguration: Error reading image color")))))
        (var _imageColor (JR/invoke _dataInputStream :jm_readUTF))
        (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _imageColor (JR/invoke (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setImageColor (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444)))
            (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _imageColor (JR/invoke (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setImageColor (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444)))
            (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _imageColor (JR/invoke (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setImageColor (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444)))
            (do
            (error (JR/newException "Exception" (string "OpenGLConfiguration: Error reading image color: " _imageColor)))))))
        (var _color (JR/invoke _dataInputStream :jm_readUTF))
        (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _color (JR/invoke (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_4444) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setColor (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_4444)))
            (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _color (JR/invoke (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_565) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setColor (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_565)))
            (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo _color (JR/invoke (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_8888) :jm_getName)) 0)
            (do
            (JR/invoke this :jm_setColor (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_8888)))
            (do
            (error (JR/newException "Exception" (string "OpenGLConfiguration: Error reading color: " _color)))))))
        (PreLogUtil/jm_put (string "Read Configuration: " (JR/invoke this :jm_toString)) this "read")))
    
(set jm_write (fn jm_write [this]
        (var _closeable (NullCloseable/jstatic_NULL_CLOSEABLE))
        (defer (do
            (JR/invoke (StreamUtil/jm_getInstance) :jm_close _closeable))
            (try
            (do
            (PreLogUtil/jm_put (string "Write Configuration: " (JR/invoke this :jm_toString)) this "write")
            (var _fileInputStreamFactory (FileStreamFactory/jm_getInstance))
            (var _fileOutputStream (JR/invoke _fileInputStreamFactory :jm_getFileOutputStreamInstance ((StringUtil/jm_getInstance) :f_EMPTY_STRING) (this :f_FILE)))
            (var _dataOutputStream (AbDataOutputStream/jnew_1 _fileOutputStream))
            (set _closeable _dataOutputStream)
            (if (JR/invoke this :jm_isOpenGL)
                (do
                (JR/invoke _dataOutputStream :jm_writeInt 1))
                (do
                (JR/invoke _dataOutputStream :jm_writeInt 0)))
            (JR/invoke _dataOutputStream :jm_writeUTF (JR/invoke (JR/invoke this :jm_getVersionSelector) :jm_getName))
            (JR/invoke _dataOutputStream :jm_writeUTF (JR/invoke (JR/invoke this :jm_getType) :jm_getName))
            (JR/invoke _dataOutputStream :jm_writeUTF (JR/invoke (JR/invoke this :jm_getImageColor) :jm_getName))
            (JR/invoke _dataOutputStream :jm_writeUTF (JR/invoke (JR/invoke this :jm_getColor) :jm_getName))
            (JR/invoke _dataOutputStream :jm_flush))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (error _e)))))))
    
(set jm_init (fn jm_init [this]
        (var _features (Features/jm_getInstance))
        (if (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_isChangedFeature ((MainFeatureFactory/jm_getInstance) :f_STATIC))
            (do
            (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
            (if (JR/invoke this :jm_isOpenGL)
                (do
                (if (or (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D))) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)))
                    (do
                    (if (not (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL)))
                        (do
                        (JR/invoke (this :f_logUtil) :jm_putF "Turning on OpenGL as Default" this ((this :f_commonStrings) :f_INIT))
                        (JR/invoke _features :jm_addDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))
                        (JR/invoke (this :f_logUtil) :jm_putF (string "Using OpenGL Type Feature: " (JR/str (JR/invoke this :jm_getType))) this ((this :f_commonStrings) :f_INIT))
                        (JR/invoke _features :jm_addDefault (JR/invoke this :jm_getType))
                        (JR/invoke (this :f_logUtil) :jm_putF (string "Using OpenGL ImageColor Feature: " (JR/str (JR/invoke this :jm_getImageColor))) this ((this :f_commonStrings) :f_INIT))
                        (JR/invoke _features :jm_addDefault (JR/invoke this :jm_getImageColor))
                        (JR/invoke (this :f_logUtil) :jm_putF (string "Using OpenGL Color Feature: " (JR/str (JR/invoke this :jm_getColor))) this ((this :f_commonStrings) :f_INIT))
                        (JR/invoke _features :jm_addDefault (JR/invoke this :jm_getColor))
                        (JR/invoke (this :f_logUtil) :jm_putF (string "Using OpenGL Version Selector Feature: " (JR/str (JR/invoke this :jm_getVersionSelector))) this ((this :f_commonStrings) :f_INIT))
                        (JR/invoke _features :jm_addDefault (JR/invoke this :jm_getVersionSelector)))))
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)" this ((this :f_commonStrings) :f_INIT)))))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF "OpenGL is Off" this ((this :f_commonStrings) :f_INIT)))))
            (do
            (if (and (JR/invoke this :jm_isOpenGL) (not (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))))
                (do
                (PreLogUtil/jm_put "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)" this ((this :f_commonStrings) :f_INIT))))))
        (PreLogUtil/jm_put (JR/invoke this :jm_toString) this ((this :f_commonStrings) :f_INIT))))
    
(set jm_update (fn jm_update [this _gameFeature _colorLocked]
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (var _modified false)
        (if (= _gameFeature (_openGLFeatureFactory :f_OPENGL))
            (do
            (if (JR/invoke _features :jm_isFeature _gameFeature)
                (do
                (if (not (JR/invoke this :jm_isOpenGL))
                    (do
                    (JR/invoke this :jm_setOpenGL true)
                    (set _modified true))))
                (do
                (if (JR/invoke this :jm_isOpenGL)
                    (do
                    (JR/invoke this :jm_setOpenGL false)
                    (set _modified true)))))))
        (if (or (= _gameFeature (_openGLFeatureFactory :f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) (= _gameFeature (_openGLFeatureFactory :f_OPENGL_AS_GAME_THREAD)))
            (do
            (if (JR/invoke _features :jm_isFeature _gameFeature)
                (do
                (if (not= _gameFeature (JR/invoke this :jm_getType))
                    (do
                    (JR/invoke this :jm_setType _gameFeature)
                    (set _modified true)))))))
        (if (or (or (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444)) (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_565))) (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_8888)))
            (do
            (if (JR/invoke _features :jm_isFeature _gameFeature)
                (do
                (if (not= (JR/invoke this :jm_getImageColor) _gameFeature)
                    (do
                    (JR/invoke this :jm_setImageColor _gameFeature)
                    (if _colorLocked
                        (do
                        (if (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_4444))
                            (do
                            (JR/invoke this :jm_setColor (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_4444)))
                            (if (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_565))
                            (do
                            (JR/invoke this :jm_setColor (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_565)))
                            (if (= _gameFeature (_openGLFeatureFactory :f_IMAGE_COLOR_DEPTH_8888))
                            (do
                            (JR/invoke this :jm_setColor (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_8888))))))))
                    (set _modified true)))))))
        (if (or (or (= _gameFeature (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_4444)) (= _gameFeature (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_565))) (= _gameFeature (_openGLFeatureFactory :f_OPENGL_COLOR_DEPTH_8888)))
            (do
            (if (JR/invoke _features :jm_isFeature _gameFeature)
                (do
                (if (not= (JR/invoke this :jm_getColor) _gameFeature)
                    (do
                    (JR/invoke this :jm_setColor _gameFeature)
                    (set _modified true)))))))
        (if (or (= _gameFeature (_openGLFeatureFactory :f_OPENGL_AUTO_SELECT)) (= _gameFeature (_openGLFeatureFactory :f_OPENGL_MINIMUM)))
            (do
            (if (JR/invoke _features :jm_isFeature _gameFeature)
                (do
                (JR/invoke this :jm_setVersionSelector _gameFeature)))
            (set _modified true)))
        (if _modified
            (do
            (JR/invoke this :jm_write)))))
    
(set jm_setOpenGL (fn jm_setOpenGL [this _opengl]
        (set (this :f_opengl) _opengl)))
    
(set jm_isOpenGL (fn jm_isOpenGL [this]
        (this :f_opengl)))
    
(set jm_setImageColor (fn jm_setImageColor [this _imageColor]
        (set (this :f_imageColor) _imageColor)))
    
(set jm_getImageColor (fn jm_getImageColor [this]
        (this :f_imageColor)))
    
(set jm_setColor (fn jm_setColor [this _color]
        (set (this :f_color) _color)))
    
(set jm_getColor (fn jm_getColor [this]
        (this :f_color)))
    
(set jm_setVersionSelector (fn jm_setVersionSelector [this _versionSelector]
        (set (this :f_versionSelector) _versionSelector)))
    
(set jm_getVersionSelector (fn jm_getVersionSelector [this]
        (this :f_versionSelector)))
    
(set jm_setType (fn jm_setType [this _type]
        (set (this :f_type) _type)))
    
(set jm_getType (fn jm_getType [this]
        (this :f_type)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _stringUtil (StringUtil/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append " isOpenGL: ")
        (JR/invoke _stringBuffer :jm_appendboolean (JR/invoke this :jm_isOpenGL))
        (JR/invoke _stringBuffer :jm_append " VersionSelector: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (JR/invoke this :jm_getVersionSelector)))
        (JR/invoke _stringBuffer :jm_append " Type: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (JR/invoke this :jm_getType)))
        (JR/invoke _stringBuffer :jm_append " Image Color: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (JR/invoke this :jm_getImageColor)))
        (JR/invoke _stringBuffer :jm_append " Color: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString (JR/invoke this :jm_getColor)))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "OpenGLConfiguration" :java-interfaces [] :jm_read jm_read :jm_read_0 jm_read :jm_write jm_write :jm_write_0 jm_write :jm_init jm_init :jm_init_0 jm_init :jm_update jm_update :types_jm_update_2 ["Any" "Feature" "BOOLEAN" ]  :jm_update_2 jm_update :jm_setOpenGL jm_setOpenGL :jm_setOpenGL_1 jm_setOpenGL :jm_isOpenGL jm_isOpenGL :jm_isOpenGL_0 jm_isOpenGL :jm_setImageColor jm_setImageColor :types_jm_setImageColor_1 ["Any" "OpenGLFeature" ]  :jm_setImageColor_1 jm_setImageColor :jm_getImageColor jm_getImageColor :jm_getImageColor_0 jm_getImageColor :jm_setColor jm_setColor :types_jm_setColor_1 ["Any" "OpenGLFeature" ]  :jm_setColor_1 jm_setColor :jm_getColor jm_getColor :jm_getColor_0 jm_getColor :jm_setVersionSelector jm_setVersionSelector :types_jm_setVersionSelector_1 ["Any" "OpenGLFeature" ]  :jm_setVersionSelector_1 jm_setVersionSelector :jm_getVersionSelector jm_getVersionSelector :jm_getVersionSelector_0 jm_getVersionSelector :jm_setType jm_setType :types_jm_setType_1 ["Any" "OpenGLFeature" ]  :jm_setType_1 jm_setType :jm_getType jm_getType :jm_getType_0 jm_getType :jm_toString jm_toString :jm_toString_0 jm_toString})


