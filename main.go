package main

import (
	"fmt"
	"time"

	"github.com/google/uuid"
)

func main() {
	for {
		fmt.Println("tick", uuid.NewString())
		time.Sleep(30 * time.Second)
	}
}
