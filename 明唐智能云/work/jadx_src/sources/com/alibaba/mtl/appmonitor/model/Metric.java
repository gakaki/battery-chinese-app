package com.alibaba.mtl.appmonitor.model;

import android.text.TextUtils;
import com.alibaba.mtl.appmonitor.c.b;
import java.util.List;
import java.util.UUID;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes.dex */
public class Metric implements b {
    private DimensionSet b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private MeasureSet f154b;
    private boolean g;
    private String o;
    private String p;
    private String r;
    private String s;
    private String z;

    @Deprecated
    public Metric() {
        this.z = null;
    }

    public Metric(String str, String str2, MeasureSet measureSet, DimensionSet dimensionSet, boolean z) {
        this.z = null;
        this.o = str;
        this.p = str2;
        this.b = dimensionSet;
        this.f154b = measureSet;
        this.s = null;
        this.g = z;
    }

    public synchronized String getTransactionId() {
        if (this.r == null) {
            this.r = UUID.randomUUID().toString() + "$" + this.o + "$" + this.p;
        }
        return this.r;
    }

    public void resetTransactionId() {
        this.r = null;
    }

    public boolean valid(DimensionValueSet dimensionValueSet, MeasureValueSet measureValueSet) {
        DimensionSet dimensionSet = this.b;
        boolean zValid = dimensionSet != null ? dimensionSet.valid(dimensionValueSet) : true;
        Metric metric = MetricRepo.getRepo().getMetric("config_prefix" + this.o, "config_prefix" + this.p);
        if (metric != null && metric.getMeasureSet() != null && measureValueSet != null && measureValueSet.getMap() != null && this.f154b != null) {
            List<Measure> measures = metric.getMeasureSet().getMeasures();
            for (String str : measureValueSet.getMap().keySet()) {
                Measure measureA = a(str, measures);
                if (measureA == null) {
                    measureA = a(str, this.f154b.getMeasures());
                }
                if (measureA == null || !measureA.valid(measureValueSet.getValue(str))) {
                    return false;
                }
            }
            return zValid;
        }
        MeasureSet measureSet = this.f154b;
        if (measureSet != null) {
            return zValid && measureSet.valid(measureValueSet);
        }
        return zValid;
    }

    private Measure a(String str, List<Measure> list) {
        if (list == null) {
            return null;
        }
        for (Measure measure : list) {
            if (TextUtils.equals(str, measure.name)) {
                return measure;
            }
        }
        return null;
    }

    public String getModule() {
        return this.o;
    }

    public String getMonitorPoint() {
        return this.p;
    }

    public DimensionSet getDimensionSet() {
        return this.b;
    }

    public MeasureSet getMeasureSet() {
        return this.f154b;
    }

    public synchronized boolean isCommitDetail() {
        if ("1".equalsIgnoreCase(this.z)) {
            return true;
        }
        if (MessageService.MSG_DB_READY_REPORT.equalsIgnoreCase(this.z)) {
            return false;
        }
        return this.g;
    }

    public int hashCode() {
        String str = this.s;
        int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
        String str2 = this.o;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.p;
        return iHashCode2 + (str3 != null ? str3.hashCode() : 0);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        Metric metric = (Metric) obj;
        String str = this.s;
        if (str == null) {
            if (metric.s != null) {
                return false;
            }
        } else if (!str.equals(metric.s)) {
            return false;
        }
        String str2 = this.o;
        if (str2 == null) {
            if (metric.o != null) {
                return false;
            }
        } else if (!str2.equals(metric.o)) {
            return false;
        }
        String str3 = this.p;
        if (str3 == null) {
            if (metric.p != null) {
                return false;
            }
        } else if (!str3.equals(metric.p)) {
            return false;
        }
        return true;
    }

    @Override // com.alibaba.mtl.appmonitor.c.b
    public void clean() {
        this.o = null;
        this.p = null;
        this.s = null;
        this.g = false;
        this.b = null;
        this.f154b = null;
        this.r = null;
    }

    @Override // com.alibaba.mtl.appmonitor.c.b
    public void fill(Object... objArr) {
        this.o = (String) objArr[0];
        this.p = (String) objArr[1];
        if (objArr.length > 2) {
            this.s = (String) objArr[2];
        }
    }

    public synchronized void setCommitDetailFromConfig(String str) {
        this.z = str;
    }
}
