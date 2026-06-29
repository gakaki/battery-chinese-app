package com.ali.alihadeviceevaluator.cpu;

/* JADX INFO: loaded from: classes.dex */
public class AliHACPUInfo {
    public int mCPUCore;
    public float mCPUMinFreq;
    public float mCPUMaxFreq = 0.0f;
    public float mCPUAvgFreq = Float.MAX_VALUE;
    public int mCPUScore = -1;
    private float[] m8CoreFreqStage = {1.9f, 1.8f, 1.7f, 1.5f, 1.4f, 1.2f, 1.0f, 0.9f, 0.8f};
    private float[] mCoreFreqStage = {2.4f, 2.2f, 2.0f, 1.8f, 1.5f, 1.3f, 1.2f, 1.0f, 0.9f};

    /* JADX WARN: Removed duplicated region for block: B:86:0x009d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:90:0x00a7 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:97:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void fetchCPUInfo() {
        /*
            r9 = this;
            java.lang.Runtime r0 = java.lang.Runtime.getRuntime()
            int r0 = r0.availableProcessors()
            r9.mCPUCore = r0
            if (r0 > 0) goto Ld
            return
        Ld:
            r1 = 0
            float[] r0 = new float[r0]     // Catch: java.lang.Throwable -> L96
            r2 = 0
            r3 = 0
            r4 = r1
        L13:
            int r5 = r9.mCPUCore     // Catch: java.lang.Throwable -> L92
            if (r3 >= r5) goto L76
            java.io.File r5 = new java.io.File     // Catch: java.lang.Throwable -> L92
            java.lang.StringBuilder r6 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L92
            r6.<init>()     // Catch: java.lang.Throwable -> L92
            java.lang.String r7 = "/sys/devices/system/cpu/cpu"
            r6.append(r7)     // Catch: java.lang.Throwable -> L92
            r6.append(r3)     // Catch: java.lang.Throwable -> L92
            java.lang.String r7 = "/cpufreq/cpuinfo_max_freq"
            r6.append(r7)     // Catch: java.lang.Throwable -> L92
            java.lang.String r6 = r6.toString()     // Catch: java.lang.Throwable -> L92
            r5.<init>(r6)     // Catch: java.lang.Throwable -> L92
            boolean r6 = r5.exists()     // Catch: java.lang.Throwable -> L92
            if (r6 != 0) goto L39
            goto L6e
        L39:
            java.io.FileReader r6 = new java.io.FileReader     // Catch: java.lang.Throwable -> L92
            r6.<init>(r5)     // Catch: java.lang.Throwable -> L92
            java.io.BufferedReader r5 = new java.io.BufferedReader     // Catch: java.lang.Throwable -> L74
            r5.<init>(r6)     // Catch: java.lang.Throwable -> L74
            java.lang.String r4 = r5.readLine()     // Catch: java.lang.Throwable -> L71
            if (r4 == 0) goto L65
            long r7 = java.lang.Long.parseLong(r4)     // Catch: java.lang.Throwable -> L71
            float r4 = (float) r7     // Catch: java.lang.Throwable -> L71
            r7 = 1232348160(0x49742400, float:1000000.0)
            float r4 = r4 / r7
            r0[r3] = r4     // Catch: java.lang.Throwable -> L71
            float r7 = r9.mCPUMaxFreq     // Catch: java.lang.Throwable -> L71
            int r7 = (r7 > r4 ? 1 : (r7 == r4 ? 0 : -1))
            if (r7 >= 0) goto L5c
            r9.mCPUMaxFreq = r4     // Catch: java.lang.Throwable -> L71
        L5c:
            float r7 = r9.mCPUMinFreq     // Catch: java.lang.Throwable -> L71
            int r7 = (r7 > r4 ? 1 : (r7 == r4 ? 0 : -1))
            if (r7 <= 0) goto L64
            r9.mCPUMinFreq = r4     // Catch: java.lang.Throwable -> L71
        L64:
            float r2 = r2 + r4
        L65:
            r6.close()     // Catch: java.io.IOException -> L69 java.lang.Throwable -> L71
            goto L6d
        L69:
            r4 = move-exception
            r4.printStackTrace()     // Catch: java.lang.Throwable -> L71
        L6d:
            r4 = r5
        L6e:
            int r3 = r3 + 1
            goto L13
        L71:
            r0 = move-exception
            r1 = r5
            goto L98
        L74:
            r0 = move-exception
            goto L94
        L76:
            r0 = 1120403456(0x42c80000, float:100.0)
            float r2 = r2 * r0
            int r0 = r9.mCPUCore     // Catch: java.lang.Throwable -> L92
            float r0 = (float) r0     // Catch: java.lang.Throwable -> L92
            float r2 = r2 / r0
            int r0 = java.lang.Math.round(r2)     // Catch: java.lang.Throwable -> L92
            int r0 = r0 / 100
            float r0 = (float) r0     // Catch: java.lang.Throwable -> L92
            r9.mCPUAvgFreq = r0     // Catch: java.lang.Throwable -> L92
            if (r4 == 0) goto Laf
            r4.close()     // Catch: java.io.IOException -> L8d
            goto Laf
        L8d:
            r0 = move-exception
            r0.printStackTrace()
            goto Laf
        L92:
            r0 = move-exception
            r6 = r1
        L94:
            r1 = r4
            goto L98
        L96:
            r0 = move-exception
            r6 = r1
        L98:
            r0.printStackTrace()     // Catch: java.lang.Throwable -> Lb0
            if (r1 == 0) goto La5
            r1.close()     // Catch: java.io.IOException -> La1
            goto La5
        La1:
            r0 = move-exception
            r0.printStackTrace()
        La5:
            if (r6 == 0) goto Laf
            r6.close()     // Catch: java.io.IOException -> Lab
            goto Laf
        Lab:
            r0 = move-exception
            r0.printStackTrace()
        Laf:
            return
        Lb0:
            r0 = move-exception
            if (r1 == 0) goto Lbb
            r1.close()     // Catch: java.io.IOException -> Lb7
            goto Lbb
        Lb7:
            r1 = move-exception
            r1.printStackTrace()
        Lbb:
            if (r6 == 0) goto Lc5
            r6.close()     // Catch: java.io.IOException -> Lc1
            goto Lc5
        Lc1:
            r1 = move-exception
            r1.printStackTrace()
        Lc5:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ali.alihadeviceevaluator.cpu.AliHACPUInfo.fetchCPUInfo():void");
    }

    public void evaluateCPUScore() {
        float[] fArr;
        fetchCPUInfo();
        int i = 8;
        if (this.mCPUCore >= 8) {
            fArr = this.m8CoreFreqStage;
        } else {
            fArr = this.mCoreFreqStage;
        }
        int i2 = 0;
        while (true) {
            if (i2 >= fArr.length) {
                i2 = 9;
                break;
            } else if (this.mCPUMaxFreq >= fArr[i2]) {
                break;
            } else {
                i2++;
            }
        }
        int i3 = 10 - i2;
        int i4 = this.mCPUCore;
        if (i4 >= 16) {
            i = 10;
        } else if (i4 >= 8) {
            i = 9;
        } else if (i4 < 6) {
            i = i4 >= 4 ? 6 : i4 >= 2 ? 4 : 0;
        }
        this.mCPUScore = (int) ((i3 * 0.6f) + (i * 0.4f));
    }
}
