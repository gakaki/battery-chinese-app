package com.taobao.monitor.adapter.device;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.opengl.GLSurfaceView;
import android.view.ViewGroup;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

/* JADX INFO: loaded from: classes2.dex */
public class ApmHardWareInfo {
    private final SharedPreferences.Editor a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    ViewGroup f346a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    a f347a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final com.taobao.monitor.adapter.device.a f348a;
    long d;
    String e;
    String f;

    public void getGpuInfo(Activity activity) {
        try {
            ViewGroup viewGroup = (ViewGroup) activity.getWindow().getDecorView();
            this.f346a = viewGroup;
            if (viewGroup != null) {
                a aVar = new a(activity);
                this.f347a = aVar;
                aVar.setAlpha(0.0f);
                this.f346a.addView(this.f347a, new ViewGroup.LayoutParams(1, 1));
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x0071, code lost:
    
        r8 = new java.io.File(r2[r3].getAbsolutePath() + "/max_freq");
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0091, code lost:
    
        if (r8.exists() != false) goto L34;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0093, code lost:
    
        r8 = new java.io.File(r2[r3].getAbsolutePath() + "/max_gpuclk");
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x00b3, code lost:
    
        if (r8.exists() == false) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x00b5, code lost:
    
        r2 = new java.io.FileReader(r8);
        r3 = new java.io.BufferedReader(r2).readLine();
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00c3, code lost:
    
        if (r3 == null) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x00c5, code lost:
    
        r6 = java.lang.Long.parseLong(r3);
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00cb, code lost:
    
        if (r6 <= 0) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x00cd, code lost:
    
        r6 = (r6 / 1000) / 1000;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00d1, code lost:
    
        r2.close();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    long a() {
        /*
            Method dump skipped, instruction units count: 230
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.monitor.adapter.device.ApmHardWareInfo.a():long");
    }

    long a(String str) {
        long jA;
        long j = 0;
        try {
            File file = new File(str);
            if (file.exists() && file.isDirectory()) {
                File[] fileArrListFiles = file.listFiles();
                if (fileArrListFiles == null) {
                    return 0L;
                }
                jA = 0;
                for (File file2 : fileArrListFiles) {
                    try {
                        if (file2 != null && file2.getName().contains("kgsl") && file2.isDirectory()) {
                            jA = a(file2.getAbsolutePath());
                            if (jA > 0) {
                                return jA;
                            }
                        }
                    } catch (Exception unused) {
                        j = jA;
                    }
                }
            } else {
                jA = 0;
            }
            File file3 = new File(str + "/max_freq");
            if (!file3.exists()) {
                file3 = new File(str + "/max_gpuclk");
            }
            if (!file3.exists()) {
                return jA;
            }
            FileReader fileReader = new FileReader(file3);
            String line = new BufferedReader(fileReader).readLine();
            if (line != null) {
                long j2 = Long.parseLong(line);
                if (j2 > 0) {
                    try {
                        jA = (j2 / 1000) / 1000;
                        j = jA;
                        fileReader.close();
                    } catch (Exception unused2) {
                        j = j2;
                    }
                } else {
                    j = j2;
                    fileReader.close();
                }
            } else {
                j = jA;
                fileReader.close();
            }
        } catch (Exception unused3) {
        }
        return j;
    }

    class b implements GLSurfaceView.Renderer {
        @Override // android.opengl.GLSurfaceView.Renderer
        public void onDrawFrame(GL10 gl10) {
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public void onSurfaceChanged(GL10 gl10, int i, int i2) {
        }

        b() {
        }

        @Override // android.opengl.GLSurfaceView.Renderer
        public void onSurfaceCreated(GL10 gl10, EGLConfig eGLConfig) {
            try {
                ApmHardWareInfo.this.e = gl10.glGetString(7937);
                ApmHardWareInfo.this.f = gl10.glGetString(7936);
                ApmHardWareInfo.this.d = ApmHardWareInfo.this.a();
                ApmHardWareInfo.this.f348a.a(ApmHardWareInfo.this.e, ApmHardWareInfo.this.f);
                ApmHardWareInfo.this.a.putString("GPU_NAME", ApmHardWareInfo.this.e);
                ApmHardWareInfo.this.a.putString("GPU_BRAND", ApmHardWareInfo.this.f);
                ApmHardWareInfo.this.a.apply();
            } catch (Throwable unused) {
            }
        }
    }

    class a extends GLSurfaceView {
        b a;

        public a(Context context) {
            super(context);
            setEGLConfigChooser(8, 8, 8, 8, 0, 0);
            b bVar = ApmHardWareInfo.this.new b();
            this.a = bVar;
            setRenderer(bVar);
        }
    }
}
