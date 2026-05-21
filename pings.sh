#! /bin/bash

# -c 1 => means "-c" -> count of "1" -> count of packets. So "-c 1" send 1 count of packet to domain/server
ping -c 1 google.com


# -w 1 => means "-w" set timeout. So "-w 1" set timeout to 1 second ( default is 10 seconds)
ping -c 1 -w 1 amazon.com
