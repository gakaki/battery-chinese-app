package com.ali.ha.datahub;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class DataHub {
    private SubProcedure mSubProcedure;
    private BizSubscriber mSubscriber;

    private DataHub() {
    }

    private static final class SingleInstanceHolder {
        public static final DataHub sInstance = new DataHub();

        private SingleInstanceHolder() {
        }
    }

    public static final DataHub getInstance() {
        return SingleInstanceHolder.sInstance;
    }

    public void publish(String str, HashMap<String, String> map) {
        BizSubscriber bizSubscriber = this.mSubscriber;
        if (bizSubscriber == null) {
            return;
        }
        bizSubscriber.pub(str, map);
    }

    public void publishABTest(String str, HashMap<String, String> map) {
        BizSubscriber bizSubscriber = this.mSubscriber;
        if (bizSubscriber == null) {
            return;
        }
        bizSubscriber.pubAB(str, map);
    }

    public void onStage(String str, String str2) {
        onStage(str, str2, System.currentTimeMillis());
    }

    public void onStage(String str, String str2, long j) {
        BizSubscriber bizSubscriber = this.mSubscriber;
        if (bizSubscriber == null) {
            return;
        }
        bizSubscriber.onStage(str, str2, j);
    }

    public void setCurrentBiz(String str, String str2) {
        BizSubscriber bizSubscriber = this.mSubscriber;
        if (bizSubscriber == null) {
            return;
        }
        bizSubscriber.setMainBiz(str, str2);
    }

    public void setCurrentBiz(String str) {
        BizSubscriber bizSubscriber = this.mSubscriber;
        if (bizSubscriber == null) {
            return;
        }
        bizSubscriber.setMainBiz(str, null);
    }

    public void onBizDataReadyStage() {
        BizSubscriber bizSubscriber = this.mSubscriber;
        if (bizSubscriber == null) {
            return;
        }
        bizSubscriber.onBizDataReadyStage();
    }

    public void init(BizSubscriber bizSubscriber) {
        if (this.mSubscriber == null) {
            this.mSubscriber = bizSubscriber;
            this.mSubProcedure = new SubProcedure(bizSubscriber);
        }
    }

    private SubProcedure subProcedure() {
        if (this.mSubProcedure == null) {
            this.mSubProcedure = new SubProcedure();
        }
        return this.mSubProcedure;
    }

    private static class SubProcedure {
        private BizSubscriber mSubscriber;

        public void onBegin(String str) {
        }

        public void onEnd(String str) {
        }

        public void onStage(String str, String str2) {
        }

        private SubProcedure() {
        }

        private SubProcedure(BizSubscriber bizSubscriber) {
            this.mSubscriber = bizSubscriber;
        }
    }
}
