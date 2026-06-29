package com.taobao.tao.log.godeye.memorydump;

import android.app.Application;
import android.util.Log;
import com.taobao.tao.log.godeye.api.control.IGodeye;
import com.taobao.tao.log.godeye.api.control.IGodeyeJointPointCenter;
import com.taobao.tao.log.godeye.api.plugin.IPluginInitializerContextAware;

/* JADX INFO: loaded from: classes2.dex */
public class MemoryDumpInitializer implements IPluginInitializerContextAware {
    public static IGodeye mGodeye;
    private static MemoryDumpInitializer mInstance;
    Application mApplication;
    private IGodeyeJointPointCenter mGodeyeJointPointCenter;
    LocalCommandSyncUtil mLocalCommandSyncUtil;
    private MemoryDumpController mMemoryDumpController;

    @Override // com.taobao.tao.log.godeye.api.plugin.IPluginInitializerContextAware
    public void init(Application application, IGodeye iGodeye) {
        if (application == null || iGodeye == null) {
            return;
        }
        try {
            if (application.getPackageManager().getPackageInfo(application.getPackageName(), 0).versionName.split("\\.").length <= 3) {
                return;
            }
            this.mApplication = application;
            mGodeye = iGodeye;
            this.mMemoryDumpController = new MemoryDumpController(application);
            this.mLocalCommandSyncUtil = new LocalCommandSyncUtil(this.mApplication, MemoryDumpController.SPGROUPNAME);
            iGodeye.registerCommandController(this.mMemoryDumpController);
            if (this.mLocalCommandSyncUtil.getRawCommandString(this.mMemoryDumpController) == null) {
                return;
            }
            this.mMemoryDumpController.installJointPoints();
        } catch (Throwable th) {
            Log.e("god_eye_memorydump", "init error", th);
        }
    }
}
