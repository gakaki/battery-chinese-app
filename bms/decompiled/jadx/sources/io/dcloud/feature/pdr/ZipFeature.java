package io.dcloud.feature.pdr;

import androidtranscoder.VideoCompressor;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.FileUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.ZipUtils;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class ZipFeature implements IFeature {

    /* JADX INFO: renamed from: a */
    HashMap<String, ArrayList<String[]>> f5884a = null;

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.ZipFeature$a */
    class RunnableC2258a implements Runnable {

        /* JADX INFO: renamed from: a */
        boolean f5885a = false;

        /* JADX INFO: renamed from: b */
        String f5886b = null;

        /* JADX INFO: renamed from: c */
        String f5887c;

        /* JADX INFO: renamed from: d */
        String f5888d;

        /* JADX INFO: renamed from: e */
        String f5889e;

        /* JADX INFO: renamed from: f */
        IWebview f5890f;

        RunnableC2258a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (this.f5885a) {
                    Logger.m5243d("compress mUnZipDirPath=" + this.f5888d + ";mZipFilePath" + this.f5887c);
                    File file = new File(this.f5888d);
                    if (!file.exists()) {
                        Deprecated_JSUtil.excCallbackError(this.f5890f, this.f5889e, StringUtil.format(DOMException.JSON_ERROR_INFO, 2, this.f5886b + " open failed:ENOENT (No such file or directory)"), true);
                    }
                    if (JSUtil.checkOperateDirErrorAndCallback(this.f5890f, this.f5889e, this.f5887c)) {
                        return;
                    }
                    File file2 = new File(this.f5887c);
                    File[] fileArrListFiles = file.isDirectory() ? file2.listFiles() : null;
                    if (file.isFile() || fileArrListFiles == null) {
                        fileArrListFiles = new File[]{file};
                    }
                    if (!FileUtil.checkPathAccord(this.f5890f.getContext(), file.getPath(), file2.getPath())) {
                        Deprecated_JSUtil.excCallbackError(this.f5890f, this.f5889e, StringUtil.format(DOMException.JSON_ERROR_INFO, 2, DOMException.MSG_PATH_NOT_PRIVATE_ERROR), true);
                        return;
                    }
                    ZipUtils.zipFiles(fileArrListFiles, file2);
                } else {
                    Logger.m5243d("decompress mUnZipDirPath=" + this.f5888d + ";mZipFilePath" + this.f5887c);
                    if (JSUtil.checkOperateDirErrorAndCallback(this.f5890f, this.f5889e, this.f5888d)) {
                        return;
                    }
                    File file3 = new File(this.f5887c);
                    if (!file3.exists()) {
                        Deprecated_JSUtil.excCallbackError(this.f5890f, this.f5889e, StringUtil.format(DOMException.JSON_ERROR_INFO, 2, this.f5886b + " open failed:ENOENT (No such file or directory)"), true);
                        return;
                    }
                    if (!FileUtil.checkPathAccord(this.f5890f.getContext(), file3.getPath(), this.f5888d)) {
                        Deprecated_JSUtil.excCallbackError(this.f5890f, this.f5889e, StringUtil.format(DOMException.JSON_ERROR_INFO, 2, DOMException.MSG_PATH_NOT_PRIVATE_ERROR), true);
                        return;
                    }
                    ZipUtils.upZipFile(file3, this.f5888d);
                }
                Deprecated_JSUtil.excCallbackSuccess(this.f5890f, this.f5889e, "");
            } catch (Exception e) {
                Deprecated_JSUtil.excCallbackError(this.f5890f, this.f5889e, StringUtil.format(DOMException.JSON_ERROR_INFO, 2, e.getMessage()), true);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6155a(RunnableC2258a runnableC2258a) {
        new Thread(runnableC2258a).start();
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        if (!PdrUtil.isEquals(str, "compress")) {
            if (!PdrUtil.isEquals(str, "decompress")) {
                if (PdrUtil.isEquals(str, "compressImage")) {
                    C2259a.m6164b(iWebview, strArr);
                    return null;
                }
                if (!PdrUtil.isEquals(str, "compressVideo")) {
                    return null;
                }
                VideoCompressor.getInstance().compressVideo(iWebview, strArr);
                return null;
            }
            RunnableC2258a runnableC2258a = new RunnableC2258a();
            runnableC2258a.f5890f = iWebview;
            runnableC2258a.f5885a = false;
            IApp iAppObtainApp = iWebview.obtainFrameView().obtainApp();
            runnableC2258a.f5887c = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), iAppObtainApp.checkPrivateDirAndCopy2Temp(strArr[0]));
            runnableC2258a.f5888d = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strArr[1]);
            runnableC2258a.f5889e = strArr[2];
            m6155a(runnableC2258a);
            return null;
        }
        RunnableC2258a runnableC2258a2 = new RunnableC2258a();
        runnableC2258a2.f5890f = iWebview;
        runnableC2258a2.f5885a = true;
        IApp iAppObtainApp2 = iWebview.obtainFrameView().obtainApp();
        runnableC2258a2.f5886b = strArr[0];
        runnableC2258a2.f5888d = iAppObtainApp2.convert2AbsFullPath(iWebview.obtainFullUrl(), strArr[0]);
        String str2 = strArr[1];
        if (str2 == null) {
            str2 = AbsoluteConst.MINI_SERVER_APP_DOC + System.currentTimeMillis();
        }
        if (!str2.endsWith(".zip")) {
            str2 = str2 + ".zip";
        }
        runnableC2258a2.f5887c = iAppObtainApp2.convert2AbsFullPath(iWebview.obtainFullUrl(), str2);
        runnableC2258a2.f5889e = strArr[2];
        m6155a(runnableC2258a2);
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f5884a = new HashMap<>(1);
    }
}
