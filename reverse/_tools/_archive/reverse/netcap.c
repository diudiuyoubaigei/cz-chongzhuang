// LD_PRELOAD shim: logs outbound/inbound TCP payloads of the target process.
// Build:  gcc -shared -fPIC -O2 -o netcap.so netcap.c -ldl
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/socket.h>
#include <sys/uio.h>
#include <netinet/in.h>
#include <arpa/inet.h>

static FILE *out = NULL;
static void ensure_out(void) {
    if (out) return;
    const char *p = getenv("NETCAP_FILE");
    if (!p) p = "/tmp/opencode/netcap.log";
    out = fopen(p, "a");
    if (out) setvbuf(out, NULL, _IOLBF, 0);
}

static void hexdump(const char *tag, int fd, const unsigned char *buf, size_t n) {
    ensure_out();
    if (!out) return;
    fprintf(out, "%s fd=%d len=%zu\n", tag, fd, n);
    for (size_t i = 0; i < n; i += 16) {
        fprintf(out, "  %04zx ", i);
        for (size_t j = 0; j < 16; j++) {
            if (i + j < n) fprintf(out, "%02x ", buf[i + j]);
            else fprintf(out, "   ");
        }
        fprintf(out, " |");
        for (size_t j = 0; j < 16 && i + j < n; j++) {
            unsigned char c = buf[i + j];
            fputc((c >= 32 && c < 127) ? c : '.', out);
        }
        fprintf(out, "|\n");
    }
    fflush(out);
}

typedef ssize_t (*send_fn)(int, const void *, size_t, int);
typedef ssize_t (*sendto_fn)(int, const void *, size_t, int, const struct sockaddr *, socklen_t);
typedef ssize_t (*recv_fn)(int, void *, size_t, int);
typedef ssize_t (*write_fn)(int, const void *, size_t);
typedef ssize_t (*writev_fn)(int, const struct iovec *, int);
typedef ssize_t (*sendmsg_fn)(int, const struct msghdr *, int);
typedef int (*connect_fn)(int, const struct sockaddr *, socklen_t);

ssize_t send(int fd, const void *buf, size_t len, int flags) {
    static send_fn real = NULL;
    if (!real) real = (send_fn)dlsym(RTLD_NEXT, "send");
    hexdump("SEND", fd, (const unsigned char *)buf, len);
    return real(fd, buf, len, flags);
}

ssize_t sendto(int fd, const void *buf, size_t len, int flags, const struct sockaddr *sa, socklen_t sl) {
    static sendto_fn real = NULL;
    if (!real) real = (sendto_fn)dlsym(RTLD_NEXT, "sendto");
    hexdump("SENDTO", fd, (const unsigned char *)buf, len);
    return real(fd, buf, len, flags, sa, sl);
}

ssize_t write(int fd, const void *buf, size_t len) {
    static write_fn real = NULL;
    if (!real) real = (write_fn)dlsym(RTLD_NEXT, "write");
    if (fd > 2) hexdump("WRITE", fd, (const unsigned char *)buf, len);
    return real(fd, buf, len);
}

ssize_t writev(int fd, const struct iovec *iov, int iovcnt) {
    static writev_fn real = NULL;
    if (!real) real = (writev_fn)dlsym(RTLD_NEXT, "writev");
    if (fd > 2) {
        for (int i = 0; i < iovcnt; i++)
            hexdump("WRITEV", fd, (const unsigned char *)iov[i].iov_base, iov[i].iov_len);
    }
    return real(fd, iov, iovcnt);
}

ssize_t sendmsg(int fd, const struct msghdr *msg, int flags) {
    static sendmsg_fn real = NULL;
    if (!real) real = (sendmsg_fn)dlsym(RTLD_NEXT, "sendmsg");
    if (fd > 2) {
        for (size_t i = 0; i < msg->msg_iovlen; i++)
            hexdump("SENDMSG", fd, (const unsigned char *)msg->msg_iov[i].iov_base, msg->msg_iov[i].iov_len);
    }
    return real(fd, msg, flags);
}

ssize_t recv(int fd, void *buf, size_t len, int flags) {
    static recv_fn real = NULL;
    if (!real) real = (recv_fn)dlsym(RTLD_NEXT, "recv");
    ssize_t n = real(fd, buf, len, flags);
    if (n > 0 && fd > 2) hexdump("RECV", fd, (const unsigned char *)buf, (size_t)n);
    return n;
}

int connect(int fd, const struct sockaddr *sa, socklen_t sl) {
    static connect_fn real = NULL;
    if (!real) real = (connect_fn)dlsym(RTLD_NEXT, "connect");
    ensure_out();
    if (out && sa && sa->sa_family == AF_INET) {
        struct sockaddr_in *s4 = (struct sockaddr_in *)sa;
        fprintf(out, "CONNECT fd=%d %s:%d\n", fd, inet_ntoa(s4->sin_addr), ntohs(s4->sin_port));
        fflush(out);
    }
    return real(fd, sa, sl);
}
