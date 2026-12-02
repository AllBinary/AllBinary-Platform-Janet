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
# package org.allbinary.image

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/io/InputStream :as InputStream)
(defn- NullImage/jstatic_NULL_IMAGE [& args] (JR/call jfile "../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- ImageFactory/jm_getInstance [& args] (JR/call jfile "./ImageFactory" "jm_getInstance" args))

# Java class ImageCacheBase
(var jproto nil)
(var jnew_0 nil)
(var jm_getImage nil)
(var jm_releaseAll nil)
(var jm_getIndexWH nil)
(var jm_getFromAvailable nil)
(var jm_get nil)
(var jm_getWithKey nil)
(var jm_createImage nil)
(var jm_createImageFromInputStream nil)
(var jm_toString nil)
(var jm_getHashtableP nil)
(var jm_init nil)
(var jm_initProgress nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ImageCacheBase" :jname "org.allbinary.image.ImageCacheBase" :f_logUtil nil :f_imageFactory nil :f_hashtable nil :f_SIZE 0 :f_widths nil :f_heights nil :f_listOfList nil :f_availableListOfList nil :f_volume 0 :f_nextIndex 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_imageFactory (ImageFactory/jm_getInstance))
    (put this :f_hashtable (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
    (put this :f_SIZE 128)
    (put this :f_widths (JR/tagArray "I" (array/new-filled (this :f_SIZE) 0)))
    (put this :f_heights (JR/tagArray "I" (array/new-filled (this :f_SIZE) 0)))
    (put this :f_listOfList (array/new-filled (this :f_SIZE) nil))
    (put this :f_availableListOfList (array/new-filled (this :f_SIZE) nil))
    (put this :f_volume 0)
    (put this :f_nextIndex 0)
        (do
            (var _index (JR/i32 (- (length (this :f_listOfList)) 1)))
            (while (>= _index 0)
                (do
            (set ((this :f_listOfList) _index) (BasicArrayListD/jnew_0)))
                (do (set _index (JR/i32 (- _index 1))))))
        (do
            (var _index (JR/i32 (- (length (this :f_availableListOfList)) 1)))
            (while (>= _index 0)
                (do
            (set ((this :f_availableListOfList) _index) (BasicArrayListD/jnew_0)))
                (do (set _index (JR/i32 (- _index 1))))))
    this))
    
(set jm_getImage (fn jm_getImage [this _resourceId]
        (var _imageCanBeNull (JR/invoke (this :f_hashtable) :jm_get _resourceId))
        (if (nil? _imageCanBeNull)
            (do
            (break (NullImage/jstatic_NULL_IMAGE))))
        (break _imageCanBeNull)))
    
(set jm_releaseAll (fn jm_releaseAll [this]
        (do
            (var _index (JR/i32 (- (length (this :f_listOfList)) 1)))
            (while (>= _index 0)
                (do
            (JR/invoke ((this :f_availableListOfList) _index) :jm_clear)
            (JR/invoke ((this :f_availableListOfList) _index) :jm_addAllList ((this :f_listOfList) _index)))
                (do (set _index (JR/i32 (- _index 1))))))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "ImageCache: ") :jm_append (JR/invoke this :jm_toString)) :jm_toString) this "releaseAll")))
    
(set jm_getIndexWH (fn jm_getIndexWH [this _width _height]
    (label jreturn
        (var _foundIndex (JR/i32 (- 1)))
        (var _size (length (this :f_widths)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (if (and (= ((this :f_widths) _index) _width) (= ((this :f_heights) _index) _height))
                (do
                (set _foundIndex _index)
                (return jreturn _foundIndex))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _foundIndex))))
    
(set jm_getFromAvailable (fn jm_getFromAvailable [this _foundIndex _width _height]
        (if (not= _foundIndex (JR/i32 (- 1)))
            (do
            (if (> (JR/invoke ((this :f_availableListOfList) _foundIndex) :jm_size) 0)
                (do
                (var _list ((this :f_availableListOfList) _foundIndex))
                (break (JR/invoke _list :jm_removeAt (JR/i32 (- (JR/invoke _list :jm_size) 1))))))))
        (break (NullImage/jstatic_NULL_IMAGE))))
    
(set jm_get (fn jm_get [this _caller _width _height]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getWithKey (fn jm_getWithKey [this _key]
        (error (JR/newException "RuntimeException"))))
    
(set jm_createImage (fn jm_createImage [this _caller _width _height]
        (JR/invoke (this :f_imageFactory) :jm_createImage _caller _width _height)))
    
(set jm_createImageFromInputStream (fn jm_createImageFromInputStream [this _key _inputStream]
        (JR/invoke (this :f_imageFactory) :jm_createImageFromInputStream _key _inputStream)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (do
            (var _index (JR/i32 (- (this :f_nextIndex) 1)))
            (while (>= _index 0)
                (do
            (var _width ((this :f_widths) _index))
            (var _height ((this :f_heights) _index))
            (var _total (JR/invoke ((this :f_listOfList) _index) :jm_size))
            (var _totalAvailable (JR/invoke ((this :f_availableListOfList) _index) :jm_size))
            (JR/invoke _stringBuffer :jm_append " w: ")
            (JR/invoke _stringBuffer :jm_appendint _width)
            (JR/invoke _stringBuffer :jm_append " h: ")
            (JR/invoke _stringBuffer :jm_appendint _height)
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
            (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_TOTAL_LABEL))
            (JR/invoke _stringBuffer :jm_appendint _total)
            (JR/invoke _stringBuffer :jm_append " available: ")
            (JR/invoke _stringBuffer :jm_appendint _totalAvailable))
                (do (set _index (JR/i32 (- _index 1))))))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_getHashtableP (fn jm_getHashtableP [this]
        (this :f_hashtable)))
    
(set jm_init (fn jm_init [this _image]
    nil))
    
(set jm_initProgress (fn jm_initProgress [this]
    nil))

(set jproto @{:java-type "ImageCacheBase" :java-interfaces [] :jm_getImage jm_getImage :types_jm_getImage_1 ["Any" "Any" ]  :jm_getImage_1 jm_getImage :jm_releaseAll jm_releaseAll :jm_releaseAll_0 jm_releaseAll :jm_getIndexWH jm_getIndexWH :jm_getIndexWH_2 jm_getIndexWH :jm_getFromAvailable jm_getFromAvailable :jm_getFromAvailable_3 jm_getFromAvailable :jm_get jm_get :types_jm_get_3 ["Any" "String" "INT" "INT" ]  :jm_get_3 jm_get :jm_getWithKey jm_getWithKey :types_jm_getWithKey_1 ["Any" "Any" ]  :jm_getWithKey_1 jm_getWithKey :jm_createImage jm_createImage :types_jm_createImage_3 ["Any" "String" "INT" "INT" ]  :jm_createImage_3 jm_createImage :jm_createImageFromInputStream jm_createImageFromInputStream :types_jm_createImageFromInputStream_2 ["Any" "Any" "InputStream" ]  :jm_createImageFromInputStream_2 jm_createImageFromInputStream :jm_toString jm_toString :jm_toString_0 jm_toString :jm_getHashtableP jm_getHashtableP :jm_getHashtableP_0 jm_getHashtableP :jm_init jm_init :types_jm_init_1 ["Any" "Image" ]  :jm_init_1 jm_init :jm_initProgress jm_initProgress :jm_initProgress_0 jm_initProgress})


