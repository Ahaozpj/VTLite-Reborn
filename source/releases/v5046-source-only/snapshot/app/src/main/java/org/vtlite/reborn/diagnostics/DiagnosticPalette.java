package org.vtlite.reborn.diagnostics;

/** Opaque, contrast-checked palette independent of Android widget defaults. */
public final class DiagnosticPalette {
    final int surface, text, secondary, disabledText, button, disabledButton, outline, accent;
    DiagnosticPalette(boolean dark, boolean amoled, int candidate) {
        surface = dark ? (amoled ? 0xff000000 : 0xff202124) : 0xffffffff;
        text = dark ? 0xfff1f1f1 : 0xff17191c;
        secondary = dark ? 0xffc7c7cc : 0xff4c5158;
        button = dark ? 0xff292a30 : 0xffeef0f4;
        disabledButton = dark ? 0xff18191c : 0xfff4f4f5;
        disabledText = dark ? 0xffa3a3aa : 0xff696d74;
        outline = dark ? 0xff85858e : 0xff747982;
        int fallback = dark ? 0xffb4a9ff : 0xff5140b5;
        accent = (candidate >>> 24) == 255 && contrast(candidate,surface)>=4.5 && contrast(candidate,button)>=4.5 ? candidate : fallback;
    }
    static double component(int c) { double s=c/255.0; return s<=0.04045?s/12.92:Math.pow((s+0.055)/1.055,2.4); }
    static double luminance(int c) { return .2126*component(c>>16&255)+.7152*component(c>>8&255)+.0722*component(c&255); }
    static double contrast(int a,int b) { double x=luminance(a),y=luminance(b);return (Math.max(x,y)+.05)/(Math.min(x,y)+.05); }
}
