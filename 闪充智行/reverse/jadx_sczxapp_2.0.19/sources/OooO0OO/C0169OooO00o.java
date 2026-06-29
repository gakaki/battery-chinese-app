package OooO0oo;

import android.content.Context;
import android.media.MediaPlayer;
import android.os.Vibrator;
import java.io.Closeable;

/* JADX INFO: renamed from: OooO0oo.OooO00o, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0169OooO00o implements MediaPlayer.OnErrorListener, Closeable {

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final Context f67OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public MediaPlayer f68OooO0O0 = null;

    /* JADX INFO: renamed from: OooO0OO, reason: collision with root package name */
    public Vibrator f69OooO0OO;

    /* JADX INFO: renamed from: OooO0Oo, reason: collision with root package name */
    public boolean f70OooO0Oo;

    /* JADX INFO: renamed from: OooO0o0, reason: collision with root package name */
    public boolean f71OooO0o0;

    public C0169OooO00o(Context context) {
        this.f67OooO00o = context;
        OooO00o();
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x003e A[Catch: all -> 0x004c, TRY_LEAVE, TryCatch #1 {, blocks: (B:3:0x0001, B:5:0x0005, B:6:0x000c, B:9:0x0038, B:8:0x0034, B:10:0x003a, B:12:0x003e), top: B:20:0x0001, inners: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final synchronized void OooO00o() {
        /*
            r7 = this;
            monitor-enter(r7)
            android.media.MediaPlayer r0 = r7.f68OooO0O0     // Catch: java.lang.Throwable -> L4c
            if (r0 != 0) goto L3a
            android.content.Context r0 = r7.f67OooO00o     // Catch: java.lang.Throwable -> L4c
            android.media.MediaPlayer r1 = new android.media.MediaPlayer     // Catch: java.lang.Throwable -> L4c
            r1.<init>()     // Catch: java.lang.Throwable -> L4c
            android.content.res.Resources r0 = r0.getResources()     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            int r2 = com.xtao.barcodescan.R.raw.mn_scan_beep     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            android.content.res.AssetFileDescriptor r0 = r0.openRawResourceFd(r2)     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            java.io.FileDescriptor r2 = r0.getFileDescriptor()     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            long r3 = r0.getStartOffset()     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            long r5 = r0.getLength()     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            r1.setDataSource(r2, r3, r5)     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            r1.setOnErrorListener(r7)     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            r0 = 3
            r1.setAudioStreamType(r0)     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            r0 = 0
            r1.setLooping(r0)     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            r1.prepare()     // Catch: java.lang.Exception -> L34 java.lang.Throwable -> L4c
            goto L38
        L34:
            r1.release()     // Catch: java.lang.Throwable -> L4c
            r1 = 0
        L38:
            r7.f68OooO0O0 = r1     // Catch: java.lang.Throwable -> L4c
        L3a:
            android.os.Vibrator r0 = r7.f69OooO0OO     // Catch: java.lang.Throwable -> L4c
            if (r0 != 0) goto L4a
            android.content.Context r0 = r7.f67OooO00o     // Catch: java.lang.Throwable -> L4c
            java.lang.String r1 = "vibrator"
            java.lang.Object r0 = r0.getSystemService(r1)     // Catch: java.lang.Throwable -> L4c
            android.os.Vibrator r0 = (android.os.Vibrator) r0     // Catch: java.lang.Throwable -> L4c
            r7.f69OooO0OO = r0     // Catch: java.lang.Throwable -> L4c
        L4a:
            monitor-exit(r7)
            return
        L4c:
            r0 = move-exception
            monitor-exit(r7)     // Catch: java.lang.Throwable -> L4c
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: OooO0oo.C0169OooO00o.OooO00o():void");
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() {
        try {
            MediaPlayer mediaPlayer = this.f68OooO0O0;
            if (mediaPlayer != null) {
                mediaPlayer.release();
                this.f68OooO0O0 = null;
            }
        } catch (Exception unused) {
        }
    }

    @Override // android.media.MediaPlayer.OnErrorListener
    public final synchronized boolean onError(MediaPlayer mediaPlayer, int i, int i2) {
        close();
        OooO00o();
        return true;
    }
}
