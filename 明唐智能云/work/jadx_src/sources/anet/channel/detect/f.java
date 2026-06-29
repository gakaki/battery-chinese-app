package anet.channel.detect;

import anet.channel.AwcnConfig;
import anet.channel.thread.ThreadPoolExecutorFactory;
import anet.channel.util.ALog;
import anet.channel.util.AppLifecycle;
import com.taobao.android.tlog.protocol.model.joint.point.BackgroundJointPoint;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class f implements AppLifecycle.AppLifecycleListener {
    final /* synthetic */ d a;

    @Override // anet.channel.util.AppLifecycle.AppLifecycleListener
    public void forground() {
    }

    f(d dVar) {
        this.a = dVar;
    }

    @Override // anet.channel.util.AppLifecycle.AppLifecycleListener
    public void background() {
        ALog.i("anet.HorseRaceDetector", BackgroundJointPoint.TYPE, null, new Object[0]);
        if (AwcnConfig.isHorseRaceEnable()) {
            ThreadPoolExecutorFactory.submitHRTask(new g(this));
        }
    }
}
