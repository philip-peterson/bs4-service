(import flask [Flask request jsonify])

;(setv app (Flask __name__))
;
; (defn [(app.route "/" :methods ["GET"])] index []
;   "<h1>Hello from Hy!</h1>")
; 
; (defn [(app.route "/greet/<name>" :methods ["GET"])] greet [name]
;   (jsonify {"message" (+ "Hello, " name "!") "language" "Hy"}))
; 
; (defn [(app.route "/echo" :methods ["POST"])] echo []
;   (let [data (request.get-json)]
;     (jsonify {"echoed" data})))

(let [app (Flask __name__)]
 (when (= __name__ "__main__")
   (app.run :port 5000 :use-reloader False :debug True)))
