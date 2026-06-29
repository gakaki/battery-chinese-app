.class public Luts/sdk/modules/xtBarcodeScan/MyApiResult;
.super Lio/dcloud/uts/UTSObject;
.source "index.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0004\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000f\u0008\u0016\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tR\u001e\u0010\u0002\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001e\u0010\u0004\u001a\u00020\u00058\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001e\u0010\u0006\u001a\u00020\u00078\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\u0016"
    }
    d2 = {
        "Luts/sdk/modules/xtBarcodeScan/MyApiResult;",
        "Lio/dcloud/uts/UTSObject;",
        "fieldA",
        "",
        "fieldB",
        "",
        "fieldC",
        "",
        "<init>",
        "(Ljava/lang/Number;ZLjava/lang/String;)V",
        "getFieldA",
        "()Ljava/lang/Number;",
        "setFieldA",
        "(Ljava/lang/Number;)V",
        "getFieldB",
        "()Z",
        "setFieldB",
        "(Z)V",
        "getFieldC",
        "()Ljava/lang/String;",
        "setFieldC",
        "(Ljava/lang/String;)V",
        "xt-barcode-scan_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private fieldA:Ljava/lang/Number;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field

.field private fieldB:Z
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field

.field private fieldC:Ljava/lang/String;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Number;ZLjava/lang/String;)V
    .locals 1

    const-string v0, "fieldA"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fieldC"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-direct {p0}, Lio/dcloud/uts/UTSObject;-><init>()V

    .line 24
    iput-object p1, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldA:Ljava/lang/Number;

    .line 26
    iput-boolean p2, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldB:Z

    .line 28
    iput-object p3, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldC:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Number;ZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const/4 p2, 0x0

    .line 23
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Luts/sdk/modules/xtBarcodeScan/MyApiResult;-><init>(Ljava/lang/Number;ZLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getFieldA()Ljava/lang/Number;
    .locals 1

    .line 24
    iget-object v0, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldA:Ljava/lang/Number;

    return-object v0
.end method

.method public getFieldB()Z
    .locals 1

    .line 26
    iget-boolean v0, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldB:Z

    return v0
.end method

.method public getFieldC()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldC:Ljava/lang/String;

    return-object v0
.end method

.method public setFieldA(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    iput-object p1, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldA:Ljava/lang/Number;

    return-void
.end method

.method public setFieldB(Z)V
    .locals 0

    .line 26
    iput-boolean p1, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldB:Z

    return-void
.end method

.method public setFieldC(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    iput-object p1, p0, Luts/sdk/modules/xtBarcodeScan/MyApiResult;->fieldC:Ljava/lang/String;

    return-void
.end method
