package org.vtlite.reborn.diagnostics;
/** Fixed callback sources and state domains. No track metadata, URI, title or player identifier. */
public final class DiagnosticPlayback {
    private static final String[] SOURCES={"VK_EXO","SIMPLE_VIDEO","EXO_MEDIA_LOAD","MUSIC_LOCAL","MUSIC_IPC"};
    private static final String[] VIDEO={"IDLE","BUFFERING","READY","ENDED"};
    private static final String[] MUSIC={"STOPPED","PLAYING","PAUSED","IDLE"};
    public static boolean stateValid(int src,int state,int ready){return src>=1&&src<=2?state>=1&&state<=4&&ready>=0&&ready<=1:(src==4||src==5)&&state>=0&&state<=3&&ready==0;}
    public static boolean errorValid(int src,int cancelled){return (src==1||src==2)&&cancelled==0||src==3&&cancelled>=0&&cancelled<=1;}
    public static String source(int src){return src>=1&&src<=SOURCES.length?SOURCES[src-1]:"UNKNOWN";}
    public static String state(int src,int state){return stateValid(src,state,0)?src<=2?VIDEO[state-1]:MUSIC[state]:"UNKNOWN";}
}
