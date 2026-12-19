#include <FTGL/ftgl.h>

#include <cstdio>

int main() {
    // A missing font file must give an error, without a GL context.
    FTPixmapFont font("does-not-exist.ttf");
    if (font.Error() == 0) {
        std::puts("expected an error for a missing font");
        return 1;
    }

    FTPoint p(1.0, 2.0, 3.0);
    if (p.X() != 1.0 || p.Y() != 2.0 || p.Z() != 3.0) {
        std::puts("FTPoint gives wrong values");
        return 1;
    }

    std::puts("ftgl ok");
    return 0;
}
