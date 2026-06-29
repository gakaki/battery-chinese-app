package com.taobao.monitor.procedure;

import com.taobao.monitor.c.a;
import com.taobao.monitor.procedure.model.Event;
import com.taobao.monitor.procedure.model.Stage;
import com.umeng.analytics.pro.d;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class ProcedureImpl implements IProcedureGroup, IValueCallback {
    private static final String TAG = "ProcedureImpl";
    private static volatile long count = System.currentTimeMillis();
    private final boolean independent;
    private IProcedureLifeCycle lifeCycle;
    private final IProcedure parent;
    private final String session;
    private Status status;
    private List<IProcedure> subProcedures;
    private String topic;
    private final Value value;

    public interface IProcedureLifeCycle {
        void begin(Value value);

        void end(Value value);

        void event(Value value, Event event);

        void stage(Value value, Stage stage);
    }

    private enum Status {
        INIT,
        RUNNING,
        STOPPED
    }

    ProcedureImpl(String str, IProcedure iProcedure, boolean z, boolean z2) {
        long j = count;
        count = 1 + j;
        this.session = String.valueOf(j);
        this.status = Status.INIT;
        this.topic = str;
        this.parent = iProcedure;
        this.independent = z;
        Value value = new Value(str, z, z2);
        this.value = value;
        if (iProcedure != null) {
            value.addProperty("parentSession", iProcedure.topicSession());
        }
        this.value.addProperty(d.aw, this.session);
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public String topic() {
        return this.topic;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public String topicSession() {
        return this.session;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure begin() {
        if (this.status == Status.INIT) {
            this.status = Status.RUNNING;
            IProcedure iProcedure = this.parent;
            if (iProcedure instanceof IProcedureGroup) {
                ((IProcedureGroup) iProcedure).addSubProcedure(this);
            }
            this.subProcedures = new LinkedList();
            a.i(TAG, this.parent, this.topic, "begin()");
            IProcedureLifeCycle iProcedureLifeCycle = this.lifeCycle;
            if (iProcedureLifeCycle != null) {
                iProcedureLifeCycle.begin(this.value);
            }
        }
        return this;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure event(String str, Map<String, Object> map) {
        if (str != null && isAlive()) {
            Event event = new Event(str, map);
            this.value.event(event);
            IProcedureLifeCycle iProcedureLifeCycle = this.lifeCycle;
            if (iProcedureLifeCycle != null) {
                iProcedureLifeCycle.event(this.value, event);
            }
            a.i(TAG, this.parent, this.topic, str);
        }
        return this;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure stage(String str, long j) {
        if (str != null && isAlive()) {
            Stage stage = new Stage(str, j);
            this.value.stage(stage);
            IProcedureLifeCycle iProcedureLifeCycle = this.lifeCycle;
            if (iProcedureLifeCycle != null) {
                iProcedureLifeCycle.stage(this.value, stage);
            }
            a.i(TAG, this.parent, this.topic, stage);
        }
        return this;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure addBiz(String str, Map<String, Object> map) {
        if (str != null && isAlive()) {
            this.value.addBiz(str, map);
            a.i(TAG, this.parent, this.topic, str);
        }
        return this;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure addBizAbTest(String str, Map<String, Object> map) {
        if (str != null && isAlive()) {
            this.value.addBizAbTest(str, map);
            a.i(TAG, this.parent, this.topic, str);
        }
        return this;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure addBizStage(String str, Map<String, Object> map) {
        if (str != null && isAlive()) {
            this.value.addBizStage(str, map);
            a.i(TAG, this.parent, this.topic, str);
        }
        return this;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure addProperty(String str, Object obj) {
        if (isAlive()) {
            this.value.addProperty(str, obj);
        }
        return this;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure addStatistic(String str, Object obj) {
        if (isAlive()) {
            this.value.addStatistic(str, obj);
        }
        return this;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public boolean isAlive() {
        return Status.STOPPED != this.status;
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure end() {
        return end(false);
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure end(boolean z) {
        if (this.status == Status.RUNNING) {
            synchronized (this.subProcedures) {
                for (IProcedure iProcedure : this.subProcedures) {
                    if (iProcedure instanceof ProcedureProxy) {
                        IProcedure iProcedureBase = ((ProcedureProxy) iProcedure).base();
                        if (iProcedureBase instanceof ProcedureImpl) {
                            ProcedureImpl procedureImpl = (ProcedureImpl) iProcedureBase;
                            if (procedureImpl.isAlive()) {
                                this.value.addSubValue(procedureImpl.value4Parent());
                            }
                            if (!procedureImpl.independent || z) {
                                iProcedureBase.end(z);
                            }
                        } else {
                            iProcedureBase.end(z);
                        }
                    } else {
                        iProcedure.end(z);
                    }
                }
            }
            if (this.parent instanceof IProcedureGroup) {
                com.taobao.monitor.a.a().handler().post(new Runnable() { // from class: com.taobao.monitor.procedure.ProcedureImpl.1
                    @Override // java.lang.Runnable
                    public void run() {
                        ((IProcedureGroup) ProcedureImpl.this.parent).removeSubProcedure(ProcedureImpl.this);
                    }
                });
            }
            IProcedure iProcedure2 = this.parent;
            if (iProcedure2 instanceof IValueCallback) {
                ((IValueCallback) iProcedure2).callback(value4Parent());
            }
            IProcedureLifeCycle iProcedureLifeCycle = this.lifeCycle;
            if (iProcedureLifeCycle != null) {
                iProcedureLifeCycle.end(this.value);
            }
            this.status = Status.STOPPED;
            a.i(TAG, this.parent, this.topic, "end()");
        }
        return this;
    }

    protected Value value4Parent() {
        return this.value.summary();
    }

    @Override // com.taobao.monitor.procedure.IProcedureGroup
    public void addSubProcedure(IProcedure iProcedure) {
        if (iProcedure == null || !isAlive()) {
            return;
        }
        synchronized (this.subProcedures) {
            this.subProcedures.add(iProcedure);
        }
    }

    @Override // com.taobao.monitor.procedure.IProcedure
    public IProcedure parent() {
        return this.parent;
    }

    @Override // com.taobao.monitor.procedure.IProcedureGroup
    public void removeSubProcedure(IProcedure iProcedure) {
        if (iProcedure != null) {
            synchronized (this.subProcedures) {
                this.subProcedures.remove(iProcedure);
            }
        }
    }

    protected void finalize() throws Throwable {
        super.finalize();
        if (this.status == Status.RUNNING) {
            a.throwException(new com.taobao.monitor.b.a("Please call end function first!"));
        }
    }

    public Value value() {
        return this.value;
    }

    public ProcedureImpl setLifeCycle(IProcedureLifeCycle iProcedureLifeCycle) {
        this.lifeCycle = iProcedureLifeCycle;
        return this;
    }

    public String toString() {
        return this.topic;
    }

    @Override // com.taobao.monitor.procedure.IValueCallback
    public void callback(Value value) {
        if (isAlive()) {
            this.value.addSubValue(value);
        }
    }
}
