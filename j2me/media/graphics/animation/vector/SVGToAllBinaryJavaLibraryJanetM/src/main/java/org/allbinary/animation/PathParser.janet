# Generated Code Do Not Modify
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../java/lang/Double :as Double)
(import ../../../java/lang/StringBuffer :as StringBuffer)
(defn- FixedPoint/jm_getInstance [& args] (JR/call jfile "./FixedPoint" "jm_getInstance" args))
(defn- PGUtil/jm_getInstance [& args] (JR/call jfile "./PGUtil" "jm_getInstance" args))

# Java class PathParser
(var jproto nil)
(var jnew_0 nil)
(var jm_tokenize nil)
(var jm_parsePath nil)
(var jm_isCommand nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathParser"} jproto))
    this))

    
(set jm_tokenize (fn jm_tokenize [_d]
    (label jreturn
        (var _tokens (BasicArrayListD/jnew_0))
        (var _sb (StringBuffer/jnew_0))
        (do
            (var _i 0)
            (while (< _i (length _d))
                (do
            (var _c (get _d _i))
            (if (or (or (or (or (= _c (get " " 0)) (= _c (get "," 0))) (= _c (get "\t" 0))) (= _c (get "\n" 0))) (= _c (get "\r" 0)))
                (do
                (if (> (:jm_length _sb) 0)
                    (do
                    (:jm_add _tokens (:jm_toString _sb))
                    (:jm_setLength _sb 0))))
                (if (or (or (or (or (or (or (or (or (or (= _c (get "M" 0)) (= _c (get "m" 0))) (= _c (get "L" 0))) (= _c (get "l" 0))) (= _c (get "V" 0))) (= _c (get "v" 0))) (= _c (get "C" 0))) (= _c (get "c" 0))) (= _c (get "Z" 0))) (= _c (get "z" 0)))
                (do
                (if (> (:jm_length _sb) 0)
                    (do
                    (:jm_add _tokens (:jm_toString _sb))
                    (:jm_setLength _sb 0)))
                (:jm_add _tokens (JR/charString _c)))
                (do
                (:jm_append _sb _c)))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (if (> (:jm_length _sb) 0)
            (do
            (:jm_add _tokens (:jm_toString _sb))))
        (var _res (array/new-filled (:jm_size _tokens) nil))
        (:jm_toArrayType _tokens _res)
        (return jreturn _res))))
    
(set jm_parsePath (fn jm_parsePath [_d _outX _outY _maxPoints]
    (label jreturn
        (var _tokens (jm_tokenize _d))
        (var _count @[0])
        (var _fixedPoint (FixedPoint/jm_getInstance))
        (var _curX 0)
        (var _curY 0)
        (var _startX 0)
        (var _startY 0)
        (var _idx 0)
        (do
            (while (< _idx (length _tokens))
                (do
            (var _tok (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))
            (var _cmd (get _tok 0))
            (if (or (= _cmd (get "M" 0)) (= _cmd (get "m" 0)))
                (do
                (var _x (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (var _y (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (if (= _cmd (get "m" 0))
                    (do
                    (set _x (JR/i32 (+ _x _curX)))
                    (set _y (JR/i32 (+ _y _curY)))))
                (set _curX _x)
                (set _curY _y)
                (set _startX _x)
                (set _startY _y)
                (set (_outX (_count 0)) _curX)
                (set (_outY (_count 0)) _curY)
                (set (_count 0) (JR/i32 (+ (_count 0) 1))))
                (if (or (= _cmd (get "L" 0)) (= _cmd (get "l" 0)))
                (do
                (var _x (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (var _y (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (if (= _cmd (get "l" 0))
                    (do
                    (set _x (JR/i32 (+ _x _curX)))
                    (set _y (JR/i32 (+ _y _curY)))))
                (set _curX _x)
                (set _curY _y)
                (set (_outX (_count 0)) _curX)
                (set (_outY (_count 0)) _curY)
                (set (_count 0) (JR/i32 (+ (_count 0) 1))))
                (if (or (= _cmd (get "V" 0)) (= _cmd (get "v" 0)))
                (do
                (var _y (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (if (= _cmd (get "v" 0))
                    (do
                    (set _y (JR/i32 (+ _y _curY)))))
                (set _curY _y)
                (set (_outX (_count 0)) _curX)
                (set (_outY (_count 0)) _curY)
                (set (_count 0) (JR/i32 (+ (_count 0) 1))))
                (if (or (= _cmd (get "C" 0)) (= _cmd (get "c" 0)))
                (do
                (var _x1 (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (var _y1 (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (var _x2 (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (var _y2 (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (var _x3 (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (var _y3 (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                (if (= _cmd (get "c" 0))
                    (do
                    (set _x1 (JR/i32 (+ _x1 _curX)))
                    (set _y1 (JR/i32 (+ _y1 _curY)))
                    (set _x2 (JR/i32 (+ _x2 _curX)))
                    (set _y2 (JR/i32 (+ _y2 _curY)))
                    (set _x3 (JR/i32 (+ _x3 _curX)))
                    (set _y3 (JR/i32 (+ _y3 _curY)))))
                (:jm_flattenCubicBezier (PGUtil/jm_getInstance) _curX _curY _x1 _y1 _x2 _y2 _x3 _y3 _outX _outY _count _maxPoints)
                (set _curX _x3)
                (set _curY _y3))
                (if (or (= _cmd (get "Z" 0)) (= _cmd (get "z" 0)))
                (do
                (set _curX _startX)
                (set _curY _startY)
                (set (_outX (_count 0)) _curX)
                (set (_outY (_count 0)) _curY)
                (set (_count 0) (JR/i32 (+ (_count 0) 1)))))))))
            (do
                (while (and (< _idx (length _tokens)) (not (jm_isCommand (_tokens _idx))))
                    (do
                (if (or (or (or (= _cmd (get "M" 0)) (= _cmd (get "m" 0))) (= _cmd (get "L" 0))) (= _cmd (get "l" 0)))
                    (do
                    (var _x (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                    (var _y (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                    (if (or (= _cmd (get "m" 0)) (= _cmd (get "l" 0)))
                        (do
                        (set _x (JR/i32 (+ _x _curX)))
                        (set _y (JR/i32 (+ _y _curY)))))
                    (set _curX _x)
                    (set _curY _y)
                    (set (_outX (_count 0)) _curX)
                    (set (_outY (_count 0)) _curY)
                    (set (_count 0) (JR/i32 (+ (_count 0) 1))))
                    (if (or (= _cmd (get "V" 0)) (= _cmd (get "v" 0)))
                    (do
                    (var _y (:jm_toFixed _fixedPoint (Double/jm_parseDouble (_tokens (do (def jold _idx) (set _idx (JR/i32 (+ _idx 1))) jold)))))
                    (if (= _cmd (get "v" 0))
                        (do
                        (set _y (JR/i32 (+ _y _curY)))))
                    (set _curY _y)
                    (set (_outX (_count 0)) _curX)
                    (set (_outY (_count 0)) _curY)
                    (set (_count 0) (JR/i32 (+ (_count 0) 1))))))))))))
        (return jreturn (_count 0)))))
    
(set jm_isCommand (fn jm_isCommand [_tok]
    (label jreturn
        (var _c (get _tok 0))
        (return jreturn (>= (JR/indexOf "MmLlVvCcZz" _c) 0)))))

(set jproto @{})


