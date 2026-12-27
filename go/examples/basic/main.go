// Example: credentials come from HITECHCLOUD_SENDER_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	sender "github.com/hitechcloudvn/hitechcloud-sender-sdk/go"
)

func main() {
	client, err := sender.NewClient(sender.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Messages.ListMessages(context.Background(), nil)
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
