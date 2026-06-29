package io.dcloud.uts;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchGroup;
import kotlin.text.MatchGroupCollection;
import kotlin.text.MatchResult;

/* JADX INFO: compiled from: String.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\n\n\u0002\u0010 \n\u0002\b\u0002\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001B\u0019\b\u0016\u0012\b\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0002¢\u0006\u0002\u0010\u0006B\u0007\b\u0016¢\u0006\u0002\u0010\u0007J\u000e\u0010\u0013\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0014J\b\u0010\u0015\u001a\u00020\u0002H\u0016R\u001a\u0010\b\u001a\u00020\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\n\u0010\u000b\"\u0004\b\f\u0010\rR\u001a\u0010\u000e\u001a\u00020\u0002X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012¨\u0006\u0016"}, m7526d2 = {"Lio/dcloud/uts/RegExpMatchArray;", "Lio/dcloud/uts/UTSArray;", "", "matchResult", "Lkotlin/text/MatchResult;", "str", "(Lkotlin/text/MatchResult;Ljava/lang/String;)V", "()V", "index", "", "getIndex", "()I", "setIndex", "(I)V", "input", "getInput", "()Ljava/lang/String;", "setInput", "(Ljava/lang/String;)V", "getData", "", "toString", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class RegExpMatchArray extends UTSArray<String> {
    private int index;
    private String input;

    public final int getIndex() {
        return this.index;
    }

    public final String getInput() {
        return this.input;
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
        return JSON.stringify$default(JSON.INSTANCE, this, null, null, 6, null);
    }

    public RegExpMatchArray(MatchResult matchResult, String str) {
        Intrinsics.checkNotNullParameter(str, "str");
        this.input = str;
        if (matchResult == null || !(!matchResult.getGroups().isEmpty())) {
            return;
        }
        MatchGroup matchGroup = matchResult.getGroups().get(0);
        Intrinsics.checkNotNull(matchGroup);
        this.index = matchGroup.getRange().getFirst();
        MatchGroupCollection groups = matchResult.getGroups();
        if (groups != null) {
            for (MatchGroup matchGroup2 : groups) {
                if (matchGroup2 != null) {
                    add(matchGroup2.getValue());
                }
            }
        }
    }

    public RegExpMatchArray() {
        this.input = "";
    }
}
