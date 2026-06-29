package com.taobao.monitor.adapter.b;

import com.mtxny.ibms.constant.URLConstant;
import com.taobao.monitor.impl.common.Global;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: SenderLiteDb.java */
/* JADX INFO: loaded from: classes2.dex */
class b implements a {
    private final File file = new File(Global.instance().context().getCacheDir() + URLConstant.sp + "apm_db.db");

    @Override // com.taobao.monitor.adapter.b.a
    public void a(String str) throws Throwable {
        try {
            b();
            if (this.file.length() >= 4194304) {
                return;
            }
            FileWriter fileWriter = null;
            try {
                FileWriter fileWriter2 = new FileWriter(this.file, true);
                try {
                    fileWriter2.append((CharSequence) str).append((CharSequence) "\n");
                    fileWriter2.close();
                } catch (Throwable th) {
                    th = th;
                    fileWriter = fileWriter2;
                    if (fileWriter != null) {
                        fileWriter.close();
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.taobao.monitor.adapter.b.a
    public List<String> a() throws Throwable {
        BufferedReader bufferedReader;
        try {
            b();
            if (this.file.length() > 0) {
                try {
                    bufferedReader = new BufferedReader(new FileReader(this.file));
                    try {
                        ArrayList arrayList = new ArrayList();
                        for (String line = bufferedReader.readLine(); line != null; line = bufferedReader.readLine()) {
                            arrayList.add(line);
                        }
                        bufferedReader.close();
                        return arrayList;
                    } catch (Throwable th) {
                        th = th;
                        if (bufferedReader != null) {
                            bufferedReader.close();
                        }
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    bufferedReader = null;
                }
            }
        } catch (Exception unused) {
        }
        return null;
    }

    @Override // com.taobao.monitor.adapter.b.a
    public void delete() {
        if (this.file.exists()) {
            this.file.delete();
        }
    }

    private void b() throws Exception {
        if (!this.file.exists()) {
            this.file.createNewFile();
        } else if (this.file.isDirectory()) {
            this.file.delete();
            this.file.createNewFile();
        }
    }
}
