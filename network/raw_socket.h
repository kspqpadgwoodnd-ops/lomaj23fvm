#ifndef RAW_SOCKET_H
#define RAW_SOCKET_H

#include <stdint.h>
#include <netinet/in.h>

int init_raw_socket();
void send_raw_packet(int sock, const void* packet, size_t len, struct sockaddr_in* dest);
unsigned short calculate_checksum(unsigned short *ptr, int nbytes);
uint32_t get_spoofed_ip();

#endif
