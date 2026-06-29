package io.dcloud.uts;

import io.dcloud.common.DHInterface.IApp;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UTSObject.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010(\n\u0002\u0010\u000e\n\u0002\b\u0003\b\u0016\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0013\u0010\b\u001a\u0004\u0018\u00010\u00072\u0006\u0010\t\u001a\u00020\u0007H\u0096\u0002J\b\u0010\n\u001a\u00020\u000bH\u0002J\u000f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000e0\rH\u0096\u0002J\u001b\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\t\u001a\u00020\u00072\b\u0010\u0010\u001a\u0004\u0018\u00010\u0007H\u0096\u0002R\u0016\u0010\u0003\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0011"}, m7526d2 = {"Lio/dcloud/uts/UTSObject;", "Lio/dcloud/uts/IUTSObject;", "()V", "propertyFields", "", "Ljava/lang/reflect/Field;", IApp.ConfigProperty.CONFIG_TARGET, "", "get", "propertyName", "init", "", "iterator", "", "", "set", "value", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public class UTSObject implements IUTSObject {
    private transient List<Field> propertyFields;
    private transient java.lang.Object target;

    private final void init() throws IllegalAccessException {
        Field field;
        Field[] fields = getClass().getDeclaredFields();
        Intrinsics.checkNotNullExpressionValue(fields, "fields");
        int length = fields.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                field = null;
                break;
            }
            field = fields[i];
            if (Intrinsics.areEqual(field.getName(), "__v_raw")) {
                break;
            } else {
                i++;
            }
        }
        if (field != null) {
            field.setAccessible(true);
            java.lang.Object obj = field.get(this);
            this.target = obj;
            Intrinsics.checkNotNull(obj);
            Field[] declaredFields = obj.getClass().getDeclaredFields();
            Intrinsics.checkNotNullExpressionValue(declaredFields, "target!!::class.java.declaredFields");
            this.propertyFields = ArraysKt.toList(declaredFields);
            return;
        }
        this.target = this;
        this.propertyFields = ArraysKt.toList(fields);
    }

    @Override // io.dcloud.uts.IUTSObject
    public Iterator<String> iterator() throws IllegalAccessException {
        if (this.target == null) {
            init();
        }
        List<Field> list = this.propertyFields;
        Intrinsics.checkNotNull(list);
        List<Field> list2 = list;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
        Iterator<T> it = list2.iterator();
        while (it.hasNext()) {
            arrayList.add(((Field) it.next()).getName());
        }
        return arrayList.iterator();
    }

    @Override // io.dcloud.uts.IUTSObject
    public java.lang.Object get(java.lang.Object propertyName) throws IllegalAccessException {
        java.lang.Object next;
        Intrinsics.checkNotNullParameter(propertyName, "propertyName");
        if (this.target == null) {
            init();
        }
        List<Field> list = this.propertyFields;
        Intrinsics.checkNotNull(list);
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            if (Intrinsics.areEqual(((Field) next).getName(), propertyName)) {
                break;
            }
        }
        Field field = (Field) next;
        if (field == null) {
            return null;
        }
        field.setAccessible(true);
        return field.get(this.target);
    }

    @Override // io.dcloud.uts.IUTSObject
    public void set(java.lang.Object propertyName, java.lang.Object value) throws IllegalAccessException {
        java.lang.Object next;
        Intrinsics.checkNotNullParameter(propertyName, "propertyName");
        if (this.target == null) {
            init();
        }
        List<Field> list = this.propertyFields;
        Intrinsics.checkNotNull(list);
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            } else {
                next = it.next();
                if (Intrinsics.areEqual(((Field) next).getName(), propertyName)) {
                    break;
                }
            }
        }
        Field field = (Field) next;
        if (field == null) {
            return;
        }
        field.setAccessible(true);
        field.set(this.target, value);
    }
}
