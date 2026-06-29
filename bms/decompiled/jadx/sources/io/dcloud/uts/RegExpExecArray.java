package io.dcloud.uts;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchGroup;
import kotlin.text.MatchGroupCollection;
import kotlin.text.MatchResult;

/* JADX INFO: compiled from: UTSRegExp.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0010\u0011\n\u0002\b\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001B\u0017\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0002¢\u0006\u0002\u0010\u0006J\u000e\u0010\u001d\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0014J\b\u0010\u001e\u001a\u00020\u0002H\u0016R\u001c\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\fR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001f\u0010\u0013\u001a\u0010\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\u0015\u0018\u00010\u0014¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u001a\u0010\u0018\u001a\u00020\u0002X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0019\u0010\u001a\"\u0004\b\u001b\u0010\u001c¨\u0006\u001f"}, m7526d2 = {"Lio/dcloud/uts/RegExpExecArray;", "Lio/dcloud/uts/UTSArray;", "", "matchResult", "Lkotlin/text/MatchResult;", "str", "(Lkotlin/text/MatchResult;Ljava/lang/String;)V", "group", "Lkotlin/text/MatchGroupCollection;", "getGroup", "()Lkotlin/text/MatchGroupCollection;", "setGroup", "(Lkotlin/text/MatchGroupCollection;)V", "index", "", "getIndex", "()I", "setIndex", "(I)V", "indices", "", "", "getIndices", "()Ljava/util/List;", "input", "getInput", "()Ljava/lang/String;", "setInput", "(Ljava/lang/String;)V", "getData", "toString", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class RegExpExecArray extends UTSArray<String> {
    private MatchGroupCollection group;
    private int index;
    private final List<Integer[]> indices;
    private String input;

    public final MatchGroupCollection getGroup() {
        return this.group;
    }

    public final int getIndex() {
        return this.index;
    }

    public final List<Integer[]> getIndices() {
        return this.indices;
    }

    public final String getInput() {
        return this.input;
    }

    public final void setGroup(MatchGroupCollection matchGroupCollection) {
        this.group = matchGroupCollection;
    }

    public final void setIndex(int i) {
        this.index = i;
    }

    public final void setInput(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.input = str;
    }

    @Override // java.util.ArrayList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final /* bridge */ boolean contains(java.lang.Object obj) {
        if (obj == null || (obj instanceof String)) {
            return contains((String) obj);
        }
        return false;
    }

    public /* bridge */ boolean contains(String str) {
        return super.contains((java.lang.Object) str);
    }

    @Override // io.dcloud.uts.UTSArray, java.util.ArrayList, java.util.AbstractList, java.util.List
    public final /* bridge */ int indexOf(java.lang.Object obj) {
        if (obj == null || (obj instanceof String)) {
            return indexOf((String) obj);
        }
        return -1;
    }

    public /* bridge */ int indexOf(String str) {
        return super.indexOf(str);
    }

    @Override // io.dcloud.uts.UTSArray, java.util.ArrayList, java.util.AbstractList, java.util.List
    public final /* bridge */ int lastIndexOf(java.lang.Object obj) {
        if (obj == null || (obj instanceof String)) {
            return lastIndexOf((String) obj);
        }
        return -1;
    }

    public /* bridge */ int lastIndexOf(String str) {
        return super.lastIndexOf(str);
    }

    @Override // io.dcloud.uts.UTSArray, java.util.ArrayList, java.util.AbstractList, java.util.List
    public final /* bridge */ String remove(int i) {
        return removeAt(i);
    }

    @Override // java.util.ArrayList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public final /* bridge */ boolean remove(java.lang.Object obj) {
        if (obj == null || (obj instanceof String)) {
            return remove((String) obj);
        }
        return false;
    }

    public /* bridge */ boolean remove(String str) {
        return super.remove((java.lang.Object) str);
    }

    @Override // io.dcloud.uts.UTSArray
    public /* bridge */ String removeAt(int i) {
        return (String) super.remove(i);
    }

    public final List<String> getData() {
        return toKotlinList();
    }

    @Override // io.dcloud.uts.UTSArray, java.util.AbstractCollection
    public String toString() {
        return "Array " + JSON.stringify$default(JSON.INSTANCE, toKotlinList(), null, null, 6, null);
    }

    public RegExpExecArray(MatchResult matchResult, String str) {
        Intrinsics.checkNotNullParameter(matchResult, "matchResult");
        Intrinsics.checkNotNullParameter(str, "str");
        this.input = str;
        this.index = matchResult.getRange().getFirst();
        this.group = matchResult.getGroups();
        for (MatchGroup matchGroup : matchResult.getGroups()) {
            if (matchGroup == null) {
                add(matchGroup);
            } else if (matchGroup.getRange().isEmpty()) {
                add(null);
            } else {
                add(matchGroup.getValue());
            }
        }
    }
}
