.class public final Lio/dcloud/uts/UTSNumber;
.super Ljava/lang/Number;
.source "Number.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/uts/UTSNumber$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0004\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\u000c\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\n\n\u0002\u0008\u0003\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\r\u0012\u0006\u0010\u0005\u001a\u00020\u0001\u00a2\u0006\u0002\u0010\u0006J\u0013\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0096\u0002J\u0008\u0010\u000f\u001a\u00020\u0010H\u0016J\u0008\u0010\u0011\u001a\u00020\u0012H\u0016J\u0008\u0010\u0013\u001a\u00020\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u0008H\u0016J\u0008\u0010\u0016\u001a\u00020\u0017H\u0016J\u0008\u0010\u0018\u001a\u00020\u0010H\u0016J\u0008\u0010\u0019\u001a\u00020\u001aH\u0016J\u0008\u0010\u001b\u001a\u00020\u001cH\u0016J\u0008\u0010\u001d\u001a\u00020\u0003H\u0016R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u001f"
    }
    d2 = {
        "Lio/dcloud/uts/UTSNumber;",
        "",
        "str",
        "",
        "(Ljava/lang/String;)V",
        "input",
        "(Ljava/lang/Number;)V",
        "value",
        "",
        "getValue",
        "()D",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "toByte",
        "",
        "toChar",
        "",
        "toDouble",
        "toFloat",
        "",
        "toInt",
        "toLong",
        "",
        "toShort",
        "",
        "toString",
        "Companion",
        "utsplugin_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lio/dcloud/uts/UTSNumber$Companion;

.field public static final EPSILON:D = 2.220446049250313E-16

.field public static final MAX_SAFE_INTEGER:J = 0x1fffffffffffffL

.field public static final MAX_VALUE:D = 1.7976931348623157E308

.field public static final MIN_SAFE_INTEGER:J = -0x1fffffffffffffL

.field public static final MIN_VALUE:D = 4.9E-324

.field public static final NEGATIVE_INFINITY:D = -Infinity

.field public static final NaN:D = NaN

.field public static final POSITIVE_INFINITY:D = Infinity


# instance fields
.field private final value:D


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lio/dcloud/uts/UTSNumber$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/dcloud/uts/UTSNumber$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/dcloud/uts/UTSNumber;->Companion:Lio/dcloud/uts/UTSNumber$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Number;)V
    .locals 2

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    .line 24
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    iput-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "str"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lio/dcloud/uts/UTSNumber;->Companion:Lio/dcloud/uts/UTSNumber$Companion;

    .line 31
    invoke-static {v0, p1}, Lio/dcloud/uts/UTSNumber$Companion;->access$from(Lio/dcloud/uts/UTSNumber$Companion;Ljava/lang/String;)Ljava/lang/Number;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    return-void
.end method


# virtual methods
.method public final bridge byteValue()B
    .locals 1

    .line 17
    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->toByte()B

    move-result v0

    return v0
.end method

.method public final bridge doubleValue()D
    .locals 2

    .line 17
    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->toDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 212
    instance-of v0, p1, Ljava/lang/Number;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 218
    :cond_0
    instance-of v0, p1, Lio/dcloud/uts/UTSNumber;

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    .line 222
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    check-cast p1, Lio/dcloud/uts/UTSNumber;

    iget-wide v1, p1, Lio/dcloud/uts/UTSNumber;->value:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-static {v0, p1}, Lio/dcloud/uts/NumberKt;->numberEquals(Ljava/lang/Number;Ljava/lang/Number;)Z

    move-result p1

    return p1

    :cond_1
    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    .line 224
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    check-cast p1, Ljava/lang/Number;

    invoke-static {v0, p1}, Lio/dcloud/uts/NumberKt;->numberEquals(Ljava/lang/Number;Ljava/lang/Number;)Z

    move-result p1

    return p1
.end method

.method public final bridge floatValue()F
    .locals 1

    .line 17
    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->toFloat()F

    move-result v0

    return v0
.end method

.method public final getValue()D
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    .line 228
    invoke-static {v0, v1}, Lio/dcloud/uts/UTSNumber$$ExternalSyntheticBackport0;->m(D)I

    move-result v0

    return v0
.end method

.method public final bridge intValue()I
    .locals 1

    .line 17
    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->toInt()I

    move-result v0

    return v0
.end method

.method public final bridge longValue()J
    .locals 2

    .line 17
    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->toLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public final bridge shortValue()S
    .locals 1

    .line 17
    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->toShort()S

    move-result v0

    return v0
.end method

.method public toByte()B
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    double-to-int v0, v0

    int-to-byte v0, v0

    return v0
.end method

.method public toChar()C
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    double-to-int v0, v0

    int-to-char v0, v0

    return v0
.end method

.method public toDouble()D
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    return-wide v0
.end method

.method public toFloat()F
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    double-to-float v0, v0

    return v0
.end method

.method public toInt()I
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    double-to-int v0, v0

    return v0
.end method

.method public toLong()J
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    double-to-long v0, v0

    return-wide v0
.end method

.method public toShort()S
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    double-to-int v0, v0

    int-to-short v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lio/dcloud/uts/UTSNumber;->value:D

    .line 232
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-static {v0, v1}, Lio/dcloud/uts/NumberKt;->toString(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
