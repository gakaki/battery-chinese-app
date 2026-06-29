.class public final Lio/dcloud/uts/NumberKt;
.super Ljava/lang/Object;
.source "Number.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0004\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u000f\u001a\u0016\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b\u001a\u0016\u0010\u000c\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u00012\u0006\u0010\n\u001a\u00020\u000b\u001a\u0016\u0010\u000e\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000f2\u0006\u0010\n\u001a\u00020\u000b\u001a\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0008\u001a\u00020\u000f\u001a\u000e\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0008\u001a\u00020\u000f\u001a\u001a\u0010\u0013\u001a\u00020\u00112\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u000f2\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u000f\u001a\u000e\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u0007\u001a\u0010\u0010\u0018\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u0007H\u0002\u001a\u001a\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u00072\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u000f\u001a\u001a\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\u0017\u001a\u00020\u00072\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u000f\u001a\u0015\u0010\u001b\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\u0015\u0010\u001d\u001a\u00020\u000b*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\r\u0010\u001f\u001a\u00020\u000f*\u00020\u000fH\u0086\u0002\u001a\u0015\u0010 \u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u001e\u001a\u00020!H\u0086\u0002\u001a\u0015\u0010 \u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\r\u0010\"\u001a\u00020\u000f*\u00020\u000fH\u0086\u0002\u001a\n\u0010#\u001a\u00020\u000f*\u00020\u000f\u001a\u0015\u0010$\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010%\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\u0015\u0010&\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010&\u001a\u00020\u0007*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u0007H\u0086\u0002\u001a\u0015\u0010\'\u001a\u00020(*\u00020\u000b2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010\'\u001a\u00020)*\u00020*2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010\'\u001a\u00020(*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000bH\u0086\u0002\u001a\u0015\u0010\'\u001a\u00020)*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020*H\u0086\u0002\u001a\u0015\u0010\'\u001a\u00020(*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010+\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0015\u0010,\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\u0015\u0010-\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\u0015\u0010.\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001e\u001a\u00020\u000fH\u0086\u0002\u001a\u0014\u0010/\u001a\u00020\u0007*\u00020\u000f2\u0008\u0008\u0002\u00100\u001a\u00020\u000f\u001a\u0012\u00101\u001a\u00020\u0007*\u00020\u000f2\u0006\u00102\u001a\u00020\u000f\u001a\u0014\u00103\u001a\u00020\u0007*\u00020\u000f2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000f\u001a\r\u00104\u001a\u00020\u000f*\u00020\u000fH\u0086\u0002\u001a\r\u00105\u001a\u00020\u000f*\u00020\u000fH\u0086\u0002\u001a\u0015\u00106\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\u001a\n\u00107\u001a\u00020\u000f*\u00020\u000f\u001a\u0015\u00108\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u000fH\u0086\u0004\"\u0014\u0010\u0000\u001a\u00020\u0001X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0002\u0010\u0003\"\u0014\u0010\u0004\u001a\u00020\u0001X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0003\u00a8\u00069"
    }
    d2 = {
        "Infinity",
        "",
        "getInfinity",
        "()D",
        "NaN",
        "getNaN",
        "bigIntToString",
        "",
        "number",
        "Ljava/math/BigDecimal;",
        "radix",
        "",
        "doubleToString",
        "value",
        "intToString",
        "",
        "isFinite",
        "",
        "isNaN",
        "numberEquals",
        "a",
        "b",
        "parseFloat",
        "string",
        "parseFloatInternal",
        "parseInt",
        "parseIntInternal",
        "and",
        "next",
        "compareTo",
        "other",
        "dec",
        "div",
        "Lio/dcloud/uts/UTSNumber;",
        "inc",
        "inv",
        "minus",
        "or",
        "plus",
        "rangeTo",
        "Lkotlin/ranges/IntRange;",
        "Lkotlin/ranges/LongRange;",
        "",
        "rem",
        "shl",
        "shr",
        "times",
        "toFixed",
        "fractionDigits",
        "toPrecision",
        "precision",
        "toString",
        "unaryMinus",
        "unaryPlus",
        "ushr",
        "valueOf",
        "xor",
        "utsplugin_release"
    }
    k = 0x2
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final Infinity:D = Infinity

.field private static final NaN:D = NaN


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static final and(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "next"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1242
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-int/2addr p0, p1

    .line 1243
    new-instance p1, Lio/dcloud/uts/UTSNumber;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {p1, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p1, Ljava/lang/Number;

    return-object p1
.end method

.method public static final bigIntToString(Ljava/math/BigDecimal;I)Ljava/lang/String;
    .locals 7

    const-string v0, "number"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "0123456789abcdefghijklmnopqrstuvwxyz"

    .line 608
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const-string v1, "this as java.lang.String).toCharArray()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 610
    invoke-virtual {p0}, Ljava/math/BigDecimal;->abs()Ljava/math/BigDecimal;

    move-result-object v1

    .line 611
    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const/4 v2, 0x1

    xor-int/2addr p0, v2

    .line 614
    new-instance v3, Ljava/math/BigDecimal;

    invoke-direct {v3, p1}, Ljava/math/BigDecimal;-><init>(I)V

    const-string p1, ""

    :goto_0
    const-string v4, "quotient"

    .line 616
    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v1

    check-cast v4, Ljava/lang/Number;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-static {v4, v6}, Lio/dcloud/uts/NumberKt;->compareTo(Ljava/lang/Number;Ljava/lang/Number;)I

    move-result v4

    if-lez v4, :cond_0

    .line 617
    invoke-virtual {v1, v3}, Ljava/math/BigDecimal;->divideAndRemainder(Ljava/math/BigDecimal;)[Ljava/math/BigDecimal;

    move-result-object v1

    .line 618
    aget-object v4, v1, v5

    .line 619
    aget-object v1, v1, v2

    .line 620
    invoke-virtual {v1}, Ljava/math/BigDecimal;->intValue()I

    move-result v1

    .line 621
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget-char v1, v0, v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    move-object v1, v4

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    .line 626
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method public static final compareTo(Ljava/lang/Number;Ljava/lang/Number;)I
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 728
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_5

    .line 729
    invoke-virtual {p0}, Ljava/lang/Number;->byteValue()B

    move-result p0

    .line 731
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 732
    :cond_0
    instance-of v0, p1, Ljava/lang/Byte;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 733
    :cond_1
    instance-of v0, p1, Ljava/lang/Short;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 734
    :cond_2
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_3

    int-to-long v0, p0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(JJ)I

    move-result p0

    goto/16 :goto_0

    .line 735
    :cond_3
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_4

    int-to-float p0, p0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto/16 :goto_0

    :cond_4
    int-to-double v0, p0

    .line 736
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto/16 :goto_0

    .line 739
    :cond_5
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_b

    .line 740
    invoke-virtual {p0}, Ljava/lang/Number;->shortValue()S

    move-result p0

    .line 742
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 743
    :cond_6
    instance-of v0, p1, Ljava/lang/Byte;

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 744
    :cond_7
    instance-of v0, p1, Ljava/lang/Short;

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 745
    :cond_8
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_9

    int-to-long v0, p0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(JJ)I

    move-result p0

    goto/16 :goto_0

    .line 746
    :cond_9
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_a

    int-to-float p0, p0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto/16 :goto_0

    :cond_a
    int-to-double v0, p0

    .line 747
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto/16 :goto_0

    .line 750
    :cond_b
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_11

    .line 751
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 753
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 754
    :cond_c
    instance-of v0, p1, Ljava/lang/Byte;

    if-eqz v0, :cond_d

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 755
    :cond_d
    instance-of v0, p1, Ljava/lang/Short;

    if-eqz v0, :cond_e

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result p0

    goto/16 :goto_0

    .line 756
    :cond_e
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_f

    int-to-long v0, p0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(JJ)I

    move-result p0

    goto/16 :goto_0

    .line 757
    :cond_f
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_10

    int-to-float p0, p0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto/16 :goto_0

    :cond_10
    int-to-double v0, p0

    .line 758
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto/16 :goto_0

    .line 761
    :cond_11
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_17

    .line 762
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 764
    instance-of p0, p1, Ljava/lang/Integer;

    if-eqz p0, :cond_12

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    int-to-long p0, p0

    invoke-static {v0, v1, p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(JJ)I

    move-result p0

    goto/16 :goto_0

    .line 765
    :cond_12
    instance-of p0, p1, Ljava/lang/Byte;

    if-eqz p0, :cond_13

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p0

    int-to-long p0, p0

    invoke-static {v0, v1, p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(JJ)I

    move-result p0

    goto/16 :goto_0

    .line 766
    :cond_13
    instance-of p0, p1, Ljava/lang/Short;

    if-eqz p0, :cond_14

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p0

    int-to-long p0, p0

    invoke-static {v0, v1, p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(JJ)I

    move-result p0

    goto/16 :goto_0

    .line 767
    :cond_14
    instance-of p0, p1, Ljava/lang/Long;

    if-eqz p0, :cond_15

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Lkotlin/jvm/internal/Intrinsics;->compare(JJ)I

    move-result p0

    goto/16 :goto_0

    .line 768
    :cond_15
    instance-of p0, p1, Ljava/lang/Float;

    if-eqz p0, :cond_16

    long-to-float p0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto/16 :goto_0

    :cond_16
    long-to-double v0, v0

    .line 769
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto/16 :goto_0

    .line 772
    :cond_17
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_1d

    .line 773
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    .line 775
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    int-to-float p1, p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto/16 :goto_0

    .line 776
    :cond_18
    instance-of v0, p1, Ljava/lang/Byte;

    if-eqz v0, :cond_19

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p1

    int-to-float p1, p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto/16 :goto_0

    .line 777
    :cond_19
    instance-of v0, p1, Ljava/lang/Short;

    if-eqz v0, :cond_1a

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p1

    int-to-float p1, p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto/16 :goto_0

    .line 778
    :cond_1a
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_1b

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    long-to-float p1, v0

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto/16 :goto_0

    .line 779
    :cond_1b
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    goto :goto_0

    :cond_1c
    float-to-double v0, p0

    .line 780
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto :goto_0

    .line 784
    :cond_1d
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 786
    instance-of p0, p1, Ljava/lang/Integer;

    if-eqz p0, :cond_1e

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    int-to-double p0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto :goto_0

    .line 787
    :cond_1e
    instance-of p0, p1, Ljava/lang/Byte;

    if-eqz p0, :cond_1f

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p0

    int-to-double p0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto :goto_0

    .line 788
    :cond_1f
    instance-of p0, p1, Ljava/lang/Short;

    if-eqz p0, :cond_20

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p0

    int-to-double p0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto :goto_0

    .line 789
    :cond_20
    instance-of p0, p1, Ljava/lang/Long;

    if-eqz p0, :cond_21

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    long-to-double p0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto :goto_0

    .line 790
    :cond_21
    instance-of p0, p1, Ljava/lang/Float;

    if-eqz p0, :cond_22

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p0

    float-to-double p0, p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    goto :goto_0

    .line 791
    :cond_22
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    :goto_0
    return p0
.end method

.method public static final dec(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1204
    instance-of v0, p0, Lio/dcloud/uts/UTSNumber;

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    if-eqz v0, :cond_0

    new-instance v0, Lio/dcloud/uts/UTSNumber;

    check-cast p0, Lio/dcloud/uts/UTSNumber;

    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v3

    add-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {v0, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1205
    :cond_0
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1206
    :cond_1
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Number;->byteValue()B

    move-result p0

    add-int/lit8 p0, p0, -0x1

    int-to-byte p0, p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1207
    :cond_2
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Number;->shortValue()S

    move-result p0

    add-int/lit8 p0, p0, -0x1

    int-to-short p0, p0

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1208
    :cond_3
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1209
    :cond_4
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    const/high16 v0, -0x40800000    # -1.0f

    add-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1210
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    add-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    :goto_0
    return-object v0
.end method

.method public static final div(DLio/dcloud/uts/UTSNumber;)D
    .locals 2

    const-string v0, "other"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1036
    invoke-virtual {p2}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method public static final div(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 14

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1043
    instance-of v0, p1, Ljava/lang/Byte;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    instance-of v0, p1, Ljava/lang/Short;

    if-nez v0, :cond_1

    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_1

    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 1044
    :goto_1
    instance-of v3, p0, Ljava/lang/Byte;

    if-nez v3, :cond_3

    instance-of v3, p0, Ljava/lang/Short;

    if-nez v3, :cond_3

    instance-of v3, p0, Ljava/lang/Integer;

    if-nez v3, :cond_3

    instance-of v3, p0, Ljava/lang/Long;

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_2
    const-wide/high16 v3, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    const-wide/high16 v5, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    const-wide/high16 v7, 0x7ff8000000000000L    # Double.NaN

    if-eqz v0, :cond_6

    .line 1050
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v13, v9, v11

    if-nez v13, :cond_9

    .line 1051
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    cmp-long v0, p0, v11

    if-nez v0, :cond_4

    .line 1053
    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    goto :goto_3

    :cond_4
    cmp-long v0, p0, v11

    if-lez v0, :cond_5

    .line 1055
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    goto :goto_3

    .line 1057
    :cond_5
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_3
    return-object p0

    .line 1062
    :cond_6
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmpg-double v13, v9, v11

    if-nez v13, :cond_9

    .line 1063
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    cmpg-double v0, p0, v11

    if-nez v0, :cond_7

    .line 1065
    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    goto :goto_4

    :cond_7
    cmpl-double v0, p0, v11

    if-lez v0, :cond_8

    .line 1067
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    goto :goto_4

    .line 1069
    :cond_8
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_4
    return-object p0

    :cond_9
    if-eqz v0, :cond_b

    if-eqz v1, :cond_b

    .line 1076
    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->rem(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1078
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_5

    .line 1081
    :cond_a
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_5

    .line 1085
    :cond_b
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 1088
    :goto_5
    instance-of p1, p1, Lio/dcloud/uts/UTSNumber;

    if-nez p1, :cond_d

    instance-of p0, p0, Lio/dcloud/uts/UTSNumber;

    if-eqz p0, :cond_c

    goto :goto_6

    .line 1093
    :cond_c
    check-cast v0, Ljava/lang/Number;

    return-object v0

    .line 1090
    :cond_d
    :goto_6
    new-instance p0, Lio/dcloud/uts/UTSNumber;

    check-cast v0, Ljava/lang/Number;

    invoke-direct {p0, v0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p0, Ljava/lang/Number;

    return-object p0
.end method

.method public static final doubleToString(DI)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x2

    const-string v1, ""

    if-lt p2, v0, :cond_a

    const/16 v0, 0x24

    if-le p2, v0, :cond_0

    goto/16 :goto_3

    .line 637
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "NaN"

    return-object p0

    :cond_1
    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpg-double v0, p0, v2

    if-nez v0, :cond_2

    const-string p0, "Infinity"

    return-object p0

    :cond_2
    const-wide/high16 v2, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpg-double v0, p0, v2

    if-nez v0, :cond_3

    const-string p0, "-Infinity"

    return-object p0

    :cond_3
    const/16 v0, 0xa

    if-ne p2, v0, :cond_4

    .line 647
    sget-object p2, Lio/dcloud/uts/android/ClassLogWrapper;->INSTANCE:Lio/dcloud/uts/android/ClassLogWrapper;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    invoke-virtual {p2, p0}, Lio/dcloud/uts/android/ClassLogWrapper;->wrapNumberText(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const-wide/16 v2, 0x0

    cmpg-double v0, p0, v2

    if-gez v0, :cond_5

    .line 656
    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    sub-double v6, v4, p0

    .line 657
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    goto :goto_0

    .line 660
    :cond_5
    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    sub-double v6, p0, v4

    :goto_0
    const-wide/high16 v8, 0x43e0000000000000L    # 9.223372036854776E18

    cmpl-double v0, v4, v8

    if-lez v0, :cond_6

    .line 667
    invoke-static {v4, v5}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object p0

    const-string p1, "valueOf(integerPart)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p2}, Lio/dcloud/uts/NumberKt;->bigIntToString(Ljava/math/BigDecimal;I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 670
    :cond_6
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-static {p0, p2}, Lio/dcloud/uts/NumberKt;->intToString(Ljava/lang/Number;I)Ljava/lang/String;

    move-result-object p0

    :goto_1
    cmpl-double p1, v6, v2

    if-lez p1, :cond_8

    .line 675
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x3c

    if-ge p1, v0, :cond_8

    int-to-double v4, p2

    .line 676
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v4

    .line 677
    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    cmpl-double p1, v4, v8

    if-lez p1, :cond_7

    .line 679
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, v4, v5}, Ljava/math/BigDecimal;-><init>(D)V

    invoke-static {v0, p2}, Lio/dcloud/uts/NumberKt;->bigIntToString(Ljava/math/BigDecimal;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 681
    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    double-to-long v0, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-static {v0, p2}, Lio/dcloud/uts/NumberKt;->intToString(Ljava/lang/Number;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    move-object v1, p1

    sub-double/2addr v6, v4

    goto :goto_1

    .line 686
    :cond_8
    move-object p1, v1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_9

    return-object p0

    .line 690
    :cond_9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x2e

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a
    :goto_3
    return-object v1
.end method

.method public static final getInfinity()D
    .locals 2

    sget-wide v0, Lio/dcloud/uts/NumberKt;->Infinity:D

    return-wide v0
.end method

.method public static final getNaN()D
    .locals 2

    sget-wide v0, Lio/dcloud/uts/NumberKt;->NaN:D

    return-wide v0
.end method

.method public static final inc(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1188
    instance-of v0, p0, Lio/dcloud/uts/UTSNumber;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    if-eqz v0, :cond_0

    new-instance v0, Lio/dcloud/uts/UTSNumber;

    check-cast p0, Lio/dcloud/uts/UTSNumber;

    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v3

    add-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {v0, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1189
    :cond_0
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1190
    :cond_1
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Number;->byteValue()B

    move-result p0

    add-int/lit8 p0, p0, 0x1

    int-to-byte p0, p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1191
    :cond_2
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Number;->shortValue()S

    move-result p0

    add-int/lit8 p0, p0, 0x1

    int-to-short p0, p0

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1192
    :cond_3
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1193
    :cond_4
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1194
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    add-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    :goto_0
    return-object v0
.end method

.method public static final intToString(Ljava/lang/Number;I)Ljava/lang/String;
    .locals 8

    const-string v0, "value"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    const-string v1, ""

    if-lt p1, v0, :cond_3

    const/16 v0, 0x24

    if-le p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    .line 586
    invoke-virtual {p0}, Ljava/lang/Number;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 591
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    :cond_2
    int-to-long v4, p1

    .line 594
    rem-long v6, v2, v4

    .line 595
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    const-string v7, "0123456789abcdefghijklmnopqrstuvwxyz"

    invoke-static {v7, v6}, Lio/dcloud/uts/StringKt;->get(Ljava/lang/String;Ljava/lang/Number;)C

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 596
    div-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_2

    .line 599
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    const-wide/16 v2, 0x0

    cmpg-double v0, p0, v2

    if-gez v0, :cond_3

    .line 600
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "-"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3
    :goto_0
    return-object v1
.end method

.method public static final inv(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1259
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    xor-int/lit8 p0, p0, -0x1

    .line 1260
    new-instance v0, Lio/dcloud/uts/UTSNumber;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {v0, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast v0, Ljava/lang/Number;

    return-object v0
.end method

.method public static final isFinite(Ljava/lang/Number;)Z
    .locals 1

    const-string v0, "number"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 358
    sget-object v0, Lio/dcloud/uts/UTSNumber;->Companion:Lio/dcloud/uts/UTSNumber$Companion;

    invoke-virtual {v0, p0}, Lio/dcloud/uts/UTSNumber$Companion;->isFinite(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final isNaN(Ljava/lang/Number;)Z
    .locals 1

    const-string v0, "number"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 366
    sget-object v0, Lio/dcloud/uts/UTSNumber;->Companion:Lio/dcloud/uts/UTSNumber$Companion;

    invoke-virtual {v0, p0}, Lio/dcloud/uts/UTSNumber$Companion;->isNaN(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final minus(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 884
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_7

    .line 885
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 887
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_4

    .line 889
    :goto_1
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {v0, p0}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    int-to-long v0, v0

    .line 892
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_2
    return-object p0

    .line 896
    :cond_4
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_5

    int-to-long v1, v0

    .line 898
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m(JJ)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_1
    .catch Ljava/lang/ArithmeticException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    int-to-double v0, v0

    .line 901
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_3
    return-object p0

    .line 905
    :cond_5
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_6

    int-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    :cond_6
    int-to-double v0, v0

    .line 906
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_8

    .line 910
    :cond_7
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_d

    .line 911
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 913
    instance-of v2, p1, Ljava/lang/Integer;

    if-eqz v2, :cond_8

    goto :goto_4

    :cond_8
    instance-of v2, p1, Ljava/lang/Byte;

    if-eqz v2, :cond_9

    goto :goto_4

    :cond_9
    instance-of v2, p1, Ljava/lang/Short;

    if-eqz v2, :cond_a

    goto :goto_4

    :cond_a
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_b

    .line 915
    :goto_4
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m(JJ)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_2
    .catch Ljava/lang/ArithmeticException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    long-to-double v0, v0

    .line 918
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_5
    return-object p0

    .line 922
    :cond_b
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_c

    long-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    :cond_c
    long-to-double v0, v0

    .line 923
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_8

    .line 926
    :cond_d
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_13

    .line 927
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 929
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_e

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 930
    :cond_e
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_f

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 931
    :cond_f
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_10

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 932
    :cond_10
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_11

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    long-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 933
    :cond_11
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_12

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_8

    :cond_12
    float-to-double v0, v0

    .line 934
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_8

    .line 938
    :cond_13
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 940
    instance-of v2, p1, Ljava/lang/Integer;

    if-eqz v2, :cond_14

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    :goto_6
    sub-double/2addr v0, v2

    goto :goto_7

    .line 941
    :cond_14
    instance-of v2, p1, Ljava/lang/Byte;

    if-eqz v2, :cond_15

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 942
    :cond_15
    instance-of v2, p1, Ljava/lang/Short;

    if-eqz v2, :cond_16

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 943
    :cond_16
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_17

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 944
    :cond_17
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_18

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 945
    :cond_18
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    goto :goto_6

    :goto_7
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 950
    :goto_8
    instance-of p1, p1, Lio/dcloud/uts/UTSNumber;

    if-nez p1, :cond_1a

    instance-of p0, p0, Lio/dcloud/uts/UTSNumber;

    if-eqz p0, :cond_19

    goto :goto_9

    .line 954
    :cond_19
    check-cast v0, Ljava/lang/Number;

    return-object v0

    .line 952
    :cond_1a
    :goto_9
    new-instance p0, Lio/dcloud/uts/UTSNumber;

    check-cast v0, Ljava/lang/Number;

    invoke-direct {p0, v0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p0, Ljava/lang/Number;

    return-object p0
.end method

.method public static final numberEquals(Ljava/lang/Number;Ljava/lang/Number;)Z
    .locals 9

    const/4 v0, 0x1

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    :cond_1
    if-nez p0, :cond_2

    return v1

    .line 256
    :cond_2
    instance-of v2, p0, Lio/dcloud/uts/UTSNumber;

    if-eqz v2, :cond_3

    instance-of v3, p1, Lio/dcloud/uts/UTSNumber;

    if-eqz v3, :cond_3

    .line 257
    check-cast p0, Lio/dcloud/uts/UTSNumber;

    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    check-cast p1, Lio/dcloud/uts/UTSNumber;

    invoke-virtual {p1}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->numberEquals(Ljava/lang/Number;Ljava/lang/Number;)Z

    move-result p0

    return p0

    :cond_3
    if-eqz v2, :cond_4

    .line 261
    check-cast p0, Lio/dcloud/uts/UTSNumber;

    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->numberEquals(Ljava/lang/Number;Ljava/lang/Number;)Z

    move-result p0

    return p0

    .line 264
    :cond_4
    instance-of v2, p1, Lio/dcloud/uts/UTSNumber;

    if-eqz v2, :cond_5

    .line 265
    check-cast p1, Lio/dcloud/uts/UTSNumber;

    invoke-virtual {p1}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->numberEquals(Ljava/lang/Number;Ljava/lang/Number;)Z

    move-result p0

    return p0

    .line 271
    :cond_5
    instance-of v2, p0, Ljava/lang/Double;

    if-eqz v2, :cond_6

    instance-of v3, p1, Ljava/lang/Double;

    if-nez v3, :cond_b

    :cond_6
    instance-of v3, p0, Ljava/lang/Float;

    if-eqz v3, :cond_7

    instance-of v4, p1, Ljava/lang/Float;

    if-nez v4, :cond_b

    .line 272
    :cond_7
    instance-of v4, p0, Ljava/lang/Integer;

    if-eqz v4, :cond_8

    instance-of v5, p1, Ljava/lang/Integer;

    if-nez v5, :cond_b

    :cond_8
    instance-of v5, p0, Ljava/lang/Long;

    if-eqz v5, :cond_9

    instance-of v6, p1, Ljava/lang/Long;

    if-nez v6, :cond_b

    .line 273
    :cond_9
    instance-of v6, p0, Ljava/lang/Short;

    if-eqz v6, :cond_a

    instance-of v7, p1, Ljava/lang/Short;

    if-nez v7, :cond_b

    :cond_a
    instance-of v7, p0, Ljava/lang/Byte;

    if-eqz v7, :cond_c

    instance-of v8, p1, Ljava/lang/Byte;

    if-eqz v8, :cond_c

    .line 274
    :cond_b
    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_c
    if-eqz v2, :cond_e

    .line 281
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_d

    .line 282
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    check-cast p1, Ljava/lang/Float;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(FLjava/lang/Float;)Z

    move-result p0

    return p0

    .line 287
    :cond_d
    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Double;D)Z

    move-result p0

    return p0

    :cond_e
    if-eqz v3, :cond_10

    .line 290
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_f

    .line 291
    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Float;F)Z

    move-result p0

    return p0

    .line 296
    :cond_f
    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Float;F)Z

    move-result p0

    return p0

    :cond_10
    if-eqz v5, :cond_13

    .line 299
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_11

    .line 300
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    check-cast p1, Ljava/lang/Double;

    invoke-static {v0, v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(DLjava/lang/Double;)Z

    move-result p0

    return p0

    .line 301
    :cond_11
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_12

    .line 302
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    check-cast p1, Ljava/lang/Float;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(FLjava/lang/Float;)Z

    move-result p0

    return p0

    .line 307
    :cond_12
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_13
    if-eqz v4, :cond_19

    .line 310
    instance-of v2, p1, Ljava/lang/Double;

    if-eqz v2, :cond_14

    .line 311
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    check-cast p1, Ljava/lang/Double;

    invoke-static {v0, v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(DLjava/lang/Double;)Z

    move-result p0

    return p0

    .line 312
    :cond_14
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_15

    .line 313
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    check-cast p1, Ljava/lang/Float;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(FLjava/lang/Float;)Z

    move-result p0

    return p0

    .line 314
    :cond_15
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_18

    .line 315
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    if-nez v2, :cond_16

    goto :goto_0

    :cond_16
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    cmp-long v2, v3, p0

    if-nez v2, :cond_17

    goto :goto_1

    :cond_17
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0

    .line 320
    :cond_18
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_19
    if-eqz v6, :cond_20

    .line 323
    instance-of v2, p1, Ljava/lang/Double;

    if-eqz v2, :cond_1a

    .line 324
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    check-cast p1, Ljava/lang/Double;

    invoke-static {v0, v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(DLjava/lang/Double;)Z

    move-result p0

    return p0

    .line 325
    :cond_1a
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_1b

    .line 326
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    check-cast p1, Ljava/lang/Float;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(FLjava/lang/Float;)Z

    move-result p0

    return p0

    .line 327
    :cond_1b
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_1e

    .line 328
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    if-nez v2, :cond_1c

    goto :goto_2

    :cond_1c
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    cmp-long v2, v3, p0

    if-nez v2, :cond_1d

    goto :goto_3

    :cond_1d
    :goto_2
    const/4 v0, 0x0

    :goto_3
    return v0

    .line 333
    :cond_1e
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p0, p1, :cond_1f

    goto :goto_4

    :cond_1f
    const/4 v0, 0x0

    :goto_4
    return v0

    :cond_20
    if-eqz v7, :cond_27

    .line 336
    instance-of v2, p1, Ljava/lang/Double;

    if-eqz v2, :cond_21

    .line 337
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    check-cast p1, Ljava/lang/Double;

    invoke-static {v0, v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(DLjava/lang/Double;)Z

    move-result p0

    return p0

    .line 338
    :cond_21
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_22

    .line 339
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    check-cast p1, Ljava/lang/Float;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(FLjava/lang/Float;)Z

    move-result p0

    return p0

    .line 340
    :cond_22
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_25

    .line 341
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    if-nez v2, :cond_23

    goto :goto_5

    :cond_23
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    cmp-long v2, v3, p0

    if-nez v2, :cond_24

    goto :goto_6

    :cond_24
    :goto_5
    const/4 v0, 0x0

    :goto_6
    return v0

    .line 346
    :cond_25
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p0, p1, :cond_26

    goto :goto_7

    :cond_26
    const/4 v0, 0x0

    :goto_7
    return v0

    .line 350
    :cond_27
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p0, p1, :cond_28

    goto :goto_8

    :cond_28
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public static final or(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "next"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1248
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    or-int/2addr p0, p1

    .line 1249
    new-instance p1, Lio/dcloud/uts/UTSNumber;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {p1, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p1, Ljava/lang/Number;

    return-object p1
.end method

.method public static final parseFloat(Ljava/lang/String;)Ljava/lang/Number;
    .locals 1

    const-string v0, "string"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 404
    invoke-static {p0}, Lio/dcloud/uts/NumberKt;->parseFloatInternal(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object p0

    .line 405
    instance-of v0, p0, Lio/dcloud/uts/UTSNumber;

    if-nez v0, :cond_0

    .line 406
    new-instance v0, Lio/dcloud/uts/UTSNumber;

    invoke-direct {v0, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast v0, Ljava/lang/Number;

    return-object v0

    :cond_0
    return-object p0
.end method

.method private static final parseFloatInternal(Ljava/lang/String;)Ljava/lang/Number;
    .locals 6

    .line 377
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 379
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "[^\\d+-.Ee]"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 383
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-interface {v1}, Lkotlin/text/MatchResult;->getRange()Lkotlin/ranges/IntRange;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-static {p0, v0, v1}, Lio/dcloud/uts/StringKt;->substring(Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;

    move-result-object v0

    .line 386
    :cond_0
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 388
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "E"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "e"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    const-string v1, "."

    .line 393
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    if-nez v0, :cond_3

    .line 395
    invoke-static {p0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    :goto_0
    check-cast p0, Ljava/lang/Number;

    return-object p0

    .line 398
    :cond_3
    invoke-static {p0}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p0

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    :goto_1
    check-cast p0, Ljava/lang/Number;

    return-object p0

    .line 389
    :cond_5
    :goto_2
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 390
    invoke-virtual {v0}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    return-object p0
.end method

.method public static final parseInt(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "string"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 513
    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->parseIntInternal(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object p0

    .line 514
    instance-of p1, p0, Lio/dcloud/uts/UTSNumber;

    if-nez p1, :cond_0

    .line 515
    new-instance p1, Lio/dcloud/uts/UTSNumber;

    invoke-direct {p1, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p1, Ljava/lang/Number;

    return-object p1

    :cond_0
    return-object p0
.end method

.method public static synthetic parseInt$default(Ljava/lang/String;Ljava/lang/Number;ILjava/lang/Object;)Ljava/lang/Number;
    .locals 0

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 511
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    :cond_0
    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->parseInt(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object p0

    return-object p0
.end method

.method public static final parseIntInternal(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "string"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 419
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    const-wide/high16 v3, 0x7ff8000000000000L    # Double.NaN

    if-eqz v2, :cond_0

    .line 420
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    return-object v0

    :cond_0
    const/4 v2, 0x0

    const/4 v5, 0x2

    if-eqz v1, :cond_3

    .line 424
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 426
    :cond_1
    new-instance v6, Lkotlin/ranges/IntRange;

    const/16 v7, 0x24

    invoke-direct {v6, v5, v7}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6, v1}, Lkotlin/collections/CollectionsKt;->contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 427
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_1

    .line 430
    :cond_2
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    return-object v0

    :cond_3
    :goto_0
    const/4 v1, 0x0

    .line 434
    :goto_1
    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/uts/StringKt;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "+"

    const/4 v7, 0x0

    .line 438
    invoke-static {v0, v6, v2, v5, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    const-string v8, "-"

    if-nez v6, :cond_5

    invoke-static {v0, v8, v2, v5, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_2

    :cond_4
    const-string v6, ""

    move-object v9, v0

    goto :goto_3

    .line 439
    :cond_5
    :goto_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-static {v0, v6, v10}, Lio/dcloud/uts/StringKt;->substring(Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;

    move-result-object v6

    .line 440
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-static {v0, v9, v7, v5, v7}, Lio/dcloud/uts/StringKt;->substring$default(Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    :goto_3
    const-string v10, "0x"

    const/16 v11, 0x10

    if-nez v1, :cond_7

    .line 448
    invoke-static {v9, v10, v2, v5, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v5, :cond_6

    .line 450
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-static {v9, v0, v7, v5, v7}, Lio/dcloud/uts/StringKt;->substring$default(Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/16 v1, 0x10

    goto :goto_4

    :cond_6
    const/16 v1, 0xa

    goto :goto_4

    :cond_7
    if-ne v1, v11, :cond_8

    .line 457
    invoke-static {v0, v10, v2, v5, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 461
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-static {v9, v0, v7, v5, v7}, Lio/dcloud/uts/StringKt;->substring$default(Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 468
    :cond_8
    :goto_4
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    const-string v5, "0123456789abcdefghijklmnopqrstuvwxyz"

    invoke-static {v5, v0, v2}, Lio/dcloud/uts/StringKt;->substring(Ljava/lang/String;Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;

    move-result-object v0

    .line 472
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->withIndex(Ljava/lang/CharSequence;)Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v9, 0x0

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlin/collections/IndexedValue;

    .line 473
    move-object v11, v0

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v5}, Lkotlin/collections/IndexedValue;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Character;

    invoke-virtual {v7}, Ljava/lang/Character;->charValue()C

    move-result v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x6

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v7

    if-gez v7, :cond_9

    .line 475
    invoke-virtual {v5}, Lkotlin/collections/IndexedValue;->getIndex()I

    move-result v0

    if-nez v0, :cond_a

    .line 490
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    return-object v0

    :cond_9
    int-to-double v11, v1

    .line 484
    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v11

    int-to-double v11, v7

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v9, v11

    goto :goto_5

    :cond_a
    const-wide v0, 0x41dfffffffc00000L    # 2.147483647E9

    cmpg-double v2, v9, v0

    if-gez v2, :cond_b

    double-to-int v0, v9

    .line 496
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    goto :goto_6

    :cond_b
    const-wide/high16 v0, 0x43e0000000000000L    # 9.223372036854776E18

    cmpg-double v2, v9, v0

    if-gez v2, :cond_c

    double-to-long v0, v9

    .line 498
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    goto :goto_6

    .line 500
    :cond_c
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 503
    :goto_6
    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 504
    invoke-static {v0}, Lio/dcloud/uts/NumberKt;->unaryMinus(Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v0

    :cond_d
    return-object v0
.end method

.method public static synthetic parseIntInternal$default(Ljava/lang/String;Ljava/lang/Number;ILjava/lang/Object;)Ljava/lang/Number;
    .locals 0

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 417
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    :cond_0
    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->parseIntInternal(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object p0

    return-object p0
.end method

.method public static final plus(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 803
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_7

    .line 804
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 806
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_4

    .line 808
    :goto_1
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {v0, p0}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m$1(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    int-to-long v0, v0

    .line 811
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    add-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_2
    return-object p0

    .line 815
    :cond_4
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_5

    int-to-long v1, v0

    .line 817
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m$1(JJ)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_1
    .catch Ljava/lang/ArithmeticException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    int-to-double v0, v0

    .line 820
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_3
    return-object p0

    .line 824
    :cond_5
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_6

    int-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    :cond_6
    int-to-double v0, v0

    .line 825
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_8

    .line 829
    :cond_7
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_d

    .line 830
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 832
    instance-of v2, p1, Ljava/lang/Integer;

    if-eqz v2, :cond_8

    goto :goto_4

    :cond_8
    instance-of v2, p1, Ljava/lang/Byte;

    if-eqz v2, :cond_9

    goto :goto_4

    :cond_9
    instance-of v2, p1, Ljava/lang/Short;

    if-eqz v2, :cond_a

    goto :goto_4

    :cond_a
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_b

    .line 834
    :goto_4
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m$1(JJ)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_2
    .catch Ljava/lang/ArithmeticException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    long-to-double v0, v0

    .line 837
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_5
    return-object p0

    .line 841
    :cond_b
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_c

    long-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    :cond_c
    long-to-double v0, v0

    .line 842
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_8

    .line 845
    :cond_d
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_13

    .line 846
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 848
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_e

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 849
    :cond_e
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_f

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 850
    :cond_f
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_10

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 851
    :cond_10
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_11

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    long-to-float v1, v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 852
    :cond_11
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_12

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_8

    :cond_12
    float-to-double v0, v0

    .line 853
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_8

    .line 857
    :cond_13
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 859
    instance-of v2, p1, Ljava/lang/Integer;

    if-eqz v2, :cond_14

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    :goto_6
    add-double/2addr v0, v2

    goto :goto_7

    .line 860
    :cond_14
    instance-of v2, p1, Ljava/lang/Byte;

    if-eqz v2, :cond_15

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 861
    :cond_15
    instance-of v2, p1, Ljava/lang/Short;

    if-eqz v2, :cond_16

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 862
    :cond_16
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_17

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 863
    :cond_17
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_18

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 864
    :cond_18
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    goto :goto_6

    :goto_7
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 869
    :goto_8
    instance-of p1, p1, Lio/dcloud/uts/UTSNumber;

    if-nez p1, :cond_1a

    instance-of p0, p0, Lio/dcloud/uts/UTSNumber;

    if-eqz p0, :cond_19

    goto :goto_9

    .line 873
    :cond_19
    check-cast v0, Ljava/lang/Number;

    return-object v0

    .line 871
    :cond_1a
    :goto_9
    new-instance p0, Lio/dcloud/uts/UTSNumber;

    check-cast v0, Ljava/lang/Number;

    invoke-direct {p0, v0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p0, Ljava/lang/Number;

    return-object p0
.end method

.method public static final plus(Ljava/lang/Number;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 877
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final rangeTo(ILjava/lang/Number;)Lkotlin/ranges/IntRange;
    .locals 1

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1301
    new-instance v0, Lkotlin/ranges/IntRange;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-direct {v0, p0, p1}, Lkotlin/ranges/IntRange;-><init>(II)V

    return-object v0
.end method

.method public static final rangeTo(Ljava/lang/Number;I)Lkotlin/ranges/IntRange;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1293
    new-instance v0, Lkotlin/ranges/IntRange;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-direct {v0, p0, p1}, Lkotlin/ranges/IntRange;-><init>(II)V

    return-object v0
.end method

.method public static final rangeTo(Ljava/lang/Number;Ljava/lang/Number;)Lkotlin/ranges/IntRange;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1289
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->rangeTo(ILjava/lang/Number;)Lkotlin/ranges/IntRange;

    move-result-object p0

    return-object p0
.end method

.method public static final rangeTo(JLjava/lang/Number;)Lkotlin/ranges/LongRange;
    .locals 3

    const-string v0, "other"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1305
    new-instance v0, Lkotlin/ranges/LongRange;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-direct {v0, p0, p1, v1, v2}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    return-object v0
.end method

.method public static final rangeTo(Ljava/lang/Number;J)Lkotlin/ranges/LongRange;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1297
    new-instance v0, Lkotlin/ranges/LongRange;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, p1, p2}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    return-object v0
.end method

.method public static final rem(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1106
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_5

    .line 1107
    invoke-virtual {p0}, Ljava/lang/Number;->byteValue()B

    move-result v0

    .line 1109
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1110
    :cond_0
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1111
    :cond_1
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1112
    :cond_2
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_3

    int-to-long v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto/16 :goto_2

    .line 1113
    :cond_3
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_4

    int-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2

    :cond_4
    int-to-double v0, v0

    .line 1114
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_2

    .line 1117
    :cond_5
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_b

    .line 1118
    invoke-virtual {p0}, Ljava/lang/Number;->shortValue()S

    move-result v0

    .line 1120
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_6

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1121
    :cond_6
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_7

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1122
    :cond_7
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_8

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1123
    :cond_8
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_9

    int-to-long v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto/16 :goto_2

    .line 1124
    :cond_9
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_a

    int-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2

    :cond_a
    int-to-double v0, v0

    .line 1125
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_2

    .line 1128
    :cond_b
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_11

    .line 1129
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 1131
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_c

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1132
    :cond_c
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_d

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1133
    :cond_d
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_e

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v1

    rem-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_2

    .line 1134
    :cond_e
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_f

    int-to-long v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto/16 :goto_2

    .line 1135
    :cond_f
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_10

    int-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2

    :cond_10
    int-to-double v0, v0

    .line 1136
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_2

    .line 1139
    :cond_11
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_17

    .line 1140
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 1142
    instance-of v2, p1, Ljava/lang/Integer;

    if-eqz v2, :cond_12

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v2

    int-to-long v2, v2

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto/16 :goto_2

    .line 1143
    :cond_12
    instance-of v2, p1, Ljava/lang/Byte;

    if-eqz v2, :cond_13

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v2

    int-to-long v2, v2

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto/16 :goto_2

    .line 1144
    :cond_13
    instance-of v2, p1, Ljava/lang/Short;

    if-eqz v2, :cond_14

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v2

    int-to-long v2, v2

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto/16 :goto_2

    .line 1145
    :cond_14
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_15

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto/16 :goto_2

    .line 1146
    :cond_15
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_16

    long-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2

    :cond_16
    long-to-double v0, v0

    .line 1147
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_2

    .line 1150
    :cond_17
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_1d

    .line 1151
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 1153
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_18

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-float v1, v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2

    .line 1154
    :cond_18
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_19

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v1

    int-to-float v1, v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2

    .line 1155
    :cond_19
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_1a

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v1

    int-to-float v1, v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2

    .line 1156
    :cond_1a
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_1b

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    long-to-float v1, v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_2

    .line 1157
    :cond_1b
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_1c

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    rem-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_2

    :cond_1c
    float-to-double v0, v0

    .line 1158
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_2

    .line 1162
    :cond_1d
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 1164
    instance-of v2, p1, Ljava/lang/Integer;

    if-eqz v2, :cond_1e

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    :goto_0
    rem-double/2addr v0, v2

    goto :goto_1

    .line 1165
    :cond_1e
    instance-of v2, p1, Ljava/lang/Byte;

    if-eqz v2, :cond_1f

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_0

    .line 1166
    :cond_1f
    instance-of v2, p1, Ljava/lang/Short;

    if-eqz v2, :cond_20

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_0

    .line 1167
    :cond_20
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_21

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_0

    .line 1168
    :cond_21
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_22

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_0

    .line 1169
    :cond_22
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    goto :goto_0

    :goto_1
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 1174
    :goto_2
    instance-of p1, p1, Lio/dcloud/uts/UTSNumber;

    if-nez p1, :cond_24

    instance-of p0, p0, Lio/dcloud/uts/UTSNumber;

    if-eqz p0, :cond_23

    goto :goto_3

    .line 1178
    :cond_23
    check-cast v0, Ljava/lang/Number;

    return-object v0

    .line 1176
    :cond_24
    :goto_3
    new-instance p0, Lio/dcloud/uts/UTSNumber;

    check-cast v0, Ljava/lang/Number;

    invoke-direct {p0, v0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p0, Ljava/lang/Number;

    return-object p0
.end method

.method public static final shl(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "next"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1270
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    shl-int/2addr p0, p1

    .line 1271
    new-instance p1, Lio/dcloud/uts/UTSNumber;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {p1, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p1, Ljava/lang/Number;

    return-object p1
.end method

.method public static final shr(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "next"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1277
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    shr-int/2addr p0, p1

    .line 1278
    new-instance p1, Lio/dcloud/uts/UTSNumber;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {p1, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p1, Ljava/lang/Number;

    return-object p1
.end method

.method public static final times(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 963
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_7

    .line 964
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 966
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_4

    .line 968
    :goto_1
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {v0, p0}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m$2(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_0
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    int-to-long v0, v0

    .line 971
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    mul-long v0, v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_2
    return-object p0

    .line 975
    :cond_4
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_5

    int-to-long v1, v0

    .line 977
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m$2(JJ)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_1
    .catch Ljava/lang/ArithmeticException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    int-to-double v0, v0

    .line 980
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_3
    return-object p0

    .line 984
    :cond_5
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_6

    int-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    :cond_6
    int-to-double v0, v0

    .line 985
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_8

    .line 989
    :cond_7
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_d

    .line 990
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 992
    instance-of v2, p1, Ljava/lang/Integer;

    if-eqz v2, :cond_8

    goto :goto_4

    :cond_8
    instance-of v2, p1, Ljava/lang/Byte;

    if-eqz v2, :cond_9

    goto :goto_4

    :cond_9
    instance-of v2, p1, Ljava/lang/Short;

    if-eqz v2, :cond_a

    goto :goto_4

    :cond_a
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_b

    .line 994
    :goto_4
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lio/dcloud/uts/NumberKt$$ExternalSyntheticBackport0;->m$2(JJ)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;
    :try_end_2
    .catch Ljava/lang/ArithmeticException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    long-to-double v0, v0

    .line 997
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    :goto_5
    return-object p0

    .line 1001
    :cond_b
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_c

    long-to-float v0, v0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    :cond_c
    long-to-double v0, v0

    .line 1002
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto/16 :goto_8

    .line 1005
    :cond_d
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_13

    .line 1006
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 1008
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_e

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 1009
    :cond_e
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_f

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 1010
    :cond_f
    instance-of v1, p1, Ljava/lang/Short;

    if-eqz v1, :cond_10

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 1011
    :cond_10
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_11

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    long-to-float v1, v1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto/16 :goto_8

    .line 1012
    :cond_11
    instance-of v1, p1, Ljava/lang/Float;

    if-eqz v1, :cond_12

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_8

    :cond_12
    float-to-double v0, v0

    .line 1013
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_8

    .line 1017
    :cond_13
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 1019
    instance-of v2, p1, Ljava/lang/Integer;

    if-eqz v2, :cond_14

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    :goto_6
    mul-double v0, v0, v2

    goto :goto_7

    .line 1020
    :cond_14
    instance-of v2, p1, Ljava/lang/Byte;

    if-eqz v2, :cond_15

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 1021
    :cond_15
    instance-of v2, p1, Ljava/lang/Short;

    if-eqz v2, :cond_16

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 1022
    :cond_16
    instance-of v2, p1, Ljava/lang/Long;

    if-eqz v2, :cond_17

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 1023
    :cond_17
    instance-of v2, p1, Ljava/lang/Float;

    if-eqz v2, :cond_18

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_6

    .line 1024
    :cond_18
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    goto :goto_6

    :goto_7
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 1028
    :goto_8
    instance-of p1, p1, Lio/dcloud/uts/UTSNumber;

    if-nez p1, :cond_1a

    instance-of p0, p0, Lio/dcloud/uts/UTSNumber;

    if-eqz p0, :cond_19

    goto :goto_9

    .line 1032
    :cond_19
    check-cast v0, Ljava/lang/Number;

    return-object v0

    .line 1030
    :cond_1a
    :goto_9
    new-instance p0, Lio/dcloud/uts/UTSNumber;

    check-cast v0, Ljava/lang/Number;

    invoke-direct {p0, v0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p0, Ljava/lang/Number;

    return-object p0
.end method

.method public static final toFixed(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fractionDigits"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-gt v0, v1, :cond_4

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    .line 534
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "-Infinity"

    return-object p0

    :cond_0
    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    .line 538
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "Infinity"

    return-object p0

    .line 542
    :cond_1
    sget-object v0, Lio/dcloud/uts/UTSNumber;->Companion:Lio/dcloud/uts/UTSNumber$Companion;

    invoke-virtual {v0, p0}, Lio/dcloud/uts/UTSNumber$Companion;->isNaN(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "NaN"

    return-object p0

    .line 548
    :cond_2
    new-instance v0, Ljava/math/BigDecimal;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    sget-object v1, Ljava/math/RoundingMode;->HALF_EVEN:Ljava/math/RoundingMode;

    invoke-virtual {v0, p1, v1}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object p1

    .line 550
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-string p0, "plainValue"

    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_3

    .line 552
    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    cmpg-double v4, v0, v2

    if-nez v4, :cond_3

    .line 557
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 559
    :cond_3
    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 564
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "%."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p1, 0x66

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format(this, *args)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic toFixed$default(Ljava/lang/Number;Ljava/lang/Number;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 528
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    :cond_0
    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->toFixed(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final toPrecision(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "precision"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 708
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "%."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0x10

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p1, 0x67

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format(this, *args)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "e+0"

    const-string v0, "e+"

    invoke-static {p0, p1, v0}, Lio/dcloud/uts/StringKt;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "e-0"

    const-string v0, "e-"

    .line 709
    invoke-static {p0, p1, v0}, Lio/dcloud/uts/StringKt;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final toString(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "radix"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 572
    instance-of v0, p0, Ljava/lang/Double;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 577
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->intToString(Ljava/lang/Number;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 574
    :cond_1
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {v0, v1, p0}, Lio/dcloud/uts/NumberKt;->doubleToString(DI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic toString$default(Ljava/lang/Number;Ljava/lang/Number;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/16 p1, 0xa

    .line 570
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    :cond_0
    invoke-static {p0, p1}, Lio/dcloud/uts/NumberKt;->toString(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final unaryMinus(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1230
    instance-of v0, p0, Lio/dcloud/uts/UTSNumber;

    if-eqz v0, :cond_0

    new-instance v0, Lio/dcloud/uts/UTSNumber;

    check-cast p0, Lio/dcloud/uts/UTSNumber;

    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v1

    neg-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {v0, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1231
    :cond_0
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    neg-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1232
    :cond_1
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Number;->byteValue()B

    move-result p0

    neg-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1233
    :cond_2
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Number;->shortValue()S

    move-result p0

    neg-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1234
    :cond_3
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    neg-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1235
    :cond_4
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    neg-float p0, p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1236
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    neg-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    :goto_0
    return-object v0
.end method

.method public static final unaryPlus(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1217
    instance-of v0, p0, Lio/dcloud/uts/UTSNumber;

    if-eqz v0, :cond_0

    new-instance v0, Lio/dcloud/uts/UTSNumber;

    check-cast p0, Lio/dcloud/uts/UTSNumber;

    invoke-virtual {p0}, Lio/dcloud/uts/UTSNumber;->getValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {v0, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1218
    :cond_0
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1219
    :cond_1
    instance-of v0, p0, Ljava/lang/Byte;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Number;->byteValue()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1220
    :cond_2
    instance-of v0, p0, Ljava/lang/Short;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Number;->shortValue()S

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1221
    :cond_3
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1222
    :cond_4
    instance-of v0, p0, Ljava/lang/Float;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    goto :goto_0

    .line 1223
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    :goto_0
    return-object v0
.end method

.method public static final ushr(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "next"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1283
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    ushr-int/2addr p0, p1

    .line 1284
    new-instance p1, Lio/dcloud/uts/UTSNumber;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {p1, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p1, Ljava/lang/Number;

    return-object p1
.end method

.method public static final valueOf(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final xor(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "next"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1254
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    xor-int/2addr p0, p1

    .line 1255
    new-instance p1, Lio/dcloud/uts/UTSNumber;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-direct {p1, p0}, Lio/dcloud/uts/UTSNumber;-><init>(Ljava/lang/Number;)V

    check-cast p1, Ljava/lang/Number;

    return-object p1
.end method
