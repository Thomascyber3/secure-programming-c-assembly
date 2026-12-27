/*
 * CYOP 635 Project 4 - Thomas R. Taylor Jr.
 * AI-assisted example independently compiled and tested in the UMGC lab.
 * Transcribed from the project report screenshots for this portfolio;
 * one closing brace at the screenshot boundary was inferred.
 * A text-input demonstration, not a production security guarantee.
 */
#include <stdio.h>
#include <string.h>

int main(void)
{
    char name[16];
    int ch;

    printf("Enter your name: ");

    /* Validate input and handle EOF or read errors */
    if (fgets(name, sizeof(name), stdin) == NULL) {
        return 1;
    }

    /* Check for and remove the newline character */
    char *newline = strchr(name, '\n');

    if (newline != NULL) {
        *newline = '\0';
    } else {
        /* Check whether input exceeds 15 characters */
        ch = getchar();

        if (ch != '\n' && ch != EOF) {
            /* Discard remaining excessive input */
            while ((ch = getchar()) != '\n' && ch != EOF) {
                /* Safely clear remaining input */
            }

            printf("Input too long\n");
            return 1;
        }

        /* Reject input if a read error occurred */
        if (ferror(stdin)) {
            return 1;
        }
    }

    printf("Accepted: %s\n", name);

    return 0;
}
