#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcgiapp.h>

#define SOCKET_PATH "127.0.0.1:9000"  // Или UNIX-сокет

int main(void) {
    FCGX_Request request;

    FCGX_Init();
    FCGX_InitRequest(&request, 0, 0);

    while (FCGX_Accept_r(&request) == 0) {
        FCGX_FPrintF(request.out,
            "Content-type: text/html\r\n\r\n"
            "<!DOCTYPE html>"
            "<html lang=\"en\">"
            "<head>"
            "<meta charset=\"UTF-8\">"
            "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">"
            "<title>Hello</title>"
            "<style>"
            "body {"
            "  margin: 0;"
            "  padding: 0;"
            "  display: flex;"
            "  align-items: center;"
            "  justify-content: center;"
            "  height: 100vh;"
            "  background-color: #111;"
            "  color: #0f0;"
            "  font-size: 5vw;"
            "  font-family: sans-serif;"
            "}"
            "</style>"
            "</head>"
            "<body>"
            "Hello, World!"
            "</body>"
            "</html>"
        );
    }

    return 0;
}
 