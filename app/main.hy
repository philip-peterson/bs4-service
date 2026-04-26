(import flask [Flask request jsonify])

(let [app (Flask __name__)]
 (when (= __name__ "__main__")
   (app.run :port 5000 :use-reloader False :debug True)))
