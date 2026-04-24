package main

import (
	"encoding/json"
	"log"
	"net/http"
	"os"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		if r.Method != http.MethodGet {
			http.Error(w, "method not allowed", http.StatusMethodNotAllowed)
			return
		}
		w.Header().Set("Content-Type", "application/json")
		_ = json.NewEncoder(w).Encode(map[string]any{
			"service": "go",
			"status":  "ok",
			"config": map[string]string{
				"database_url":  os.Getenv("DATABASE_URI"),
				"redis_endpoint": os.Getenv("REDIS_ENDPOINT"),
			},
		})
	})
	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}
	log.Printf("go service listening on %s", port)
	log.Fatal(http.ListenAndServe(":"+port, nil))
}
