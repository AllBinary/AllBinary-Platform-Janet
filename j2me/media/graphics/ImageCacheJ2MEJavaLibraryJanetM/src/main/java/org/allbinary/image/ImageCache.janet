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
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- ResourceUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/data/resource/ResourceUtil" "jm_getInstance" args))
(defn- GDResources/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/gd/resource/GDResources" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- Memory/jm_getInfo [& args] (JR/call jfile "../../../org/allbinary/system/Memory" "jm_getInfo" args))
(import ../../../java/lang/Thread :as Thread)
(import ./ImageCacheBase :as ImageCacheBase)

# Java class ImageCache
(var jproto nil)
(var jcell_NULL_IMAGE_CACHE :jnone)
(var jstatic_NULL_IMAGE_CACHE nil)
(var jsetstatic_NULL_IMAGE_CACHE nil)
(var jnew_0 nil)
(var jm_addListener nil)
(var jm_getIndex nil)
(var jm_get nil)
(var jm_getWithKey nil)
(var jm_loadImageForAnimation nil)
(var jm_progressEnded nil)
(var jm_runTask nil)
(var jm_isLazy nil)

(set jstatic_NULL_IMAGE_CACHE (fn jstatic_NULL_IMAGE_CACHE []
  (when (= jcell_NULL_IMAGE_CACHE :jnone) (set jcell_NULL_IMAGE_CACHE (jnew_0)))
  jcell_NULL_IMAGE_CACHE))
(set jsetstatic_NULL_IMAGE_CACHE (fn jsetstatic_NULL_IMAGE_CACHE [value] (set jcell_NULL_IMAGE_CACHE value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ImageCache" :jname "org.allbinary.image.ImageCache" :f_commonStrings nil :f_tsUtil nil} jproto))
    (JR/initReceiver this ImageCacheBase/jproto ImageCacheBase/jnew_0)
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))
    
(set jm_addListener (fn jm_addListener [this _renderer]
    nil))
    
(set jm_getIndex (fn jm_getIndex [this _key]
    (label jreturn
        (var _gdResources (GDResources/jm_getInstance))
        (var _resourceStringArray (_gdResources :f_resourceStringArray))
        (var _size (length _resourceStringArray))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (if (= (_resourceStringArray _index) _key)
                (do
                (return jreturn _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "unable to find key: ") :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _key)) :jm_toString) this ((this :f_commonStrings) :f_RUN))
        (error (JR/newException "RuntimeException")))))
    
(set jm_get (fn jm_get [this _caller _width _height]
        (var _foundIndex (JR/invoke this :jm_getIndexWH _width _height))
        (var _image (JR/invoke this :jm_getFromAvailable _foundIndex _width _height))
        (if (= _image (NullImage/jstatic_NULL_IMAGE))
            (do
            (set (this :f_volume) (JR/add (this :f_volume) (JR/i32 (* _width _height)) true))
            (if (> (this :f_volume) 32000)
                (do
                (JR/invoke (this :f_tsUtil) :jm_gc)
                (set (this :f_volume) 0)))
            (set _image (JR/invoke this :jm_createImage _caller _width _height))
            (var _widths (this :f_widths))
            (if (> (this :f_nextIndex) (JR/i32 (- (length _widths) 1)))
                (do
                (if (= _foundIndex (JR/i32 (- 1)))
                    (do
                    (set _foundIndex (this :f_nextIndex))
                    (set (_widths (this :f_nextIndex)) _width)
                    (set ((this :f_heights) (this :f_nextIndex)) _height)
                    (set (this :f_nextIndex) (JR/i32 (+ (this :f_nextIndex) 1)))))
                (JR/invoke ((this :f_listOfList) _foundIndex) :jm_add _image)))))
        _image))
    
(set jm_getWithKey (fn jm_getWithKey [this _key]
        (var _image (JR/invoke this :jm_getImage _key))
        (if (= _image (NullImage/jstatic_NULL_IMAGE))
            (do
            (var _resourceUtil (ResourceUtil/jm_getInstance))
            (var _resourceInputStream (JR/invoke _resourceUtil :jm_getResourceAsStream _key))
            (if (nil? _resourceInputStream)
                (do
                (error (JR/newException "RuntimeException" (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Image resource is not available for key: ") :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _key)) :jm_toString)))))
            (try
                (do
                (set _image (JR/invoke this :jm_createImageFromInputStream _key _resourceInputStream)))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put "Exception: Trying Again After GC" this ((this :f_commonStrings) :f_GET) _e)
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "InputStream: ") :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _resourceInputStream)) :jm_toString) this ((this :f_commonStrings) :f_GET))
                (JR/invoke (this :f_tsUtil) :jm_gc)
                (JR/invoke (this :f_tsUtil) :jm_gc)
                (JR/invoke (this :f_logUtil) :jm_putF (Memory/jm_getInfo) this ((this :f_commonStrings) :f_GET))
                (Thread/jm_sleep 100)
                (set _image (JR/invoke this :jm_createImageFromInputStream _key _resourceInputStream)))))
            (if (J2MEUtil/jm_isHTML)
                (do
                nil)
                (do
                (JR/invoke _resourceInputStream :jm_close)))
            (JR/invoke (this :f_hashtable) :jm_put _key _image)))
        _image))
    
(set jm_loadImageForAnimation (fn jm_loadImageForAnimation [this]
    nil))
    
(set jm_progressEnded (fn jm_progressEnded [this]
    nil))
    
(set jm_runTask (fn jm_runTask [this]
    nil))
    
(set jm_isLazy (fn jm_isLazy [this]
        false))

(set jproto (table/setproto @{:java-type "ImageCache" :java-interfaces [] :jm_addListener jm_addListener :types_jm_addListener_1 ["Any" "Any" ]  :jm_addListener_1 jm_addListener :jm_getIndex jm_getIndex :types_jm_getIndex_1 ["Any" "Any" ]  :jm_getIndex_1 jm_getIndex :jm_get jm_get :types_jm_get_3 ["Any" "String" "INT" "INT" ]  :jm_get_3 jm_get :jm_getWithKey jm_getWithKey :types_jm_getWithKey_1 ["Any" "Any" ]  :jm_getWithKey_1 jm_getWithKey :jm_loadImageForAnimation jm_loadImageForAnimation :jm_loadImageForAnimation_0 jm_loadImageForAnimation :jm_progressEnded jm_progressEnded :jm_progressEnded_0 jm_progressEnded :jm_runTask jm_runTask :jm_runTask_0 jm_runTask :jm_isLazy jm_isLazy :jm_isLazy_0 jm_isLazy} ImageCacheBase/jproto))


