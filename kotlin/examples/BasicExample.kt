// Example: credentials come from HITECHCLOUD_SENDER_KEY.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-sender-kotlin:0.2.0.
package vn.hitechcloud.kotlin.sender.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.sender.ApiException
import vn.hitechcloud.kotlin.sender.Sender

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Sender()
        try {
            val result = client.messages.listMessages()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
