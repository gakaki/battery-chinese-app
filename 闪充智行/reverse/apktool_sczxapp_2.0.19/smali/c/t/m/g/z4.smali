.class public Lc/t/m/g/z4;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static final a:[Ljava/lang/String;

.field public static final b:[Ljava/text/DecimalFormat;

.field public static final c:[Ljava/lang/StringBuffer;

.field public static final d:Ljava/text/FieldPosition;

.field public static e:[J

.field public static final f:[B


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    const/16 v0, 0xb

    .line 1
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lc/t/m/g/z4;->a:[Ljava/lang/String;

    .line 2
    new-array v1, v0, [Ljava/text/DecimalFormat;

    sput-object v1, Lc/t/m/g/z4;->b:[Ljava/text/DecimalFormat;

    .line 3
    new-array v1, v0, [Ljava/lang/StringBuffer;

    sput-object v1, Lc/t/m/g/z4;->c:[Ljava/lang/StringBuffer;

    .line 4
    new-instance v1, Ljava/text/FieldPosition;

    const/4 v2, -0x1

    invoke-direct {v1, v2}, Ljava/text/FieldPosition;-><init>(I)V

    sput-object v1, Lc/t/m/g/z4;->d:Ljava/text/FieldPosition;

    .line 6
    new-array v0, v0, [J

    sput-object v0, Lc/t/m/g/z4;->e:[J

    .line 10
    new-instance v0, Ljava/text/DecimalFormatSymbols;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, v1}, Ljava/text/DecimalFormatSymbols;-><init>(Ljava/util/Locale;)V

    const-string v1, "0"

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 11
    :goto_0
    sget-object v4, Lc/t/m/g/z4;->b:[Ljava/text/DecimalFormat;

    array-length v5, v4

    if-ge v3, v5, :cond_1

    .line 12
    sget-object v5, Lc/t/m/g/z4;->a:[Ljava/lang/String;

    aput-object v1, v5, v3

    .line 13
    new-instance v5, Ljava/text/DecimalFormat;

    invoke-direct {v5, v1, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    aput-object v5, v4, v3

    if-nez v3, :cond_0

    .line 15
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 17
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x30

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 18
    sget-object v4, Lc/t/m/g/z4;->c:[Ljava/lang/StringBuffer;

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 21
    :cond_1
    sget-object v0, Lc/t/m/g/z4;->e:[J

    const-wide/16 v3, 0x1

    aput-wide v3, v0, v2

    const/4 v0, 0x1

    .line 22
    :goto_1
    sget-object v1, Lc/t/m/g/z4;->e:[J

    array-length v3, v1

    if-ge v0, v3, :cond_2

    add-int/lit8 v3, v0, -0x1

    .line 23
    aget-wide v3, v1, v3

    const-wide/16 v5, 0xa

    mul-long v3, v3, v5

    aput-wide v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 27
    :cond_2
    new-array v0, v2, [B

    sput-object v0, Lc/t/m/g/z4;->f:[B

    return-void
.end method

.method public static a(Z)I
    .locals 0

    return p0
.end method

.method public static a(DI)Ljava/lang/String;
    .locals 4

    if-ltz p2, :cond_1

    .line 1
    sget-object v0, Lc/t/m/g/z4;->b:[Ljava/text/DecimalFormat;

    array-length v1, v0

    const/4 v2, 0x0

    if-ge p2, v1, :cond_0

    .line 2
    sget-object v1, Lc/t/m/g/z4;->f:[B

    monitor-enter v1

    .line 3
    :try_start_0
    aget-object v0, v0, p2

    .line 4
    sget-object v3, Lc/t/m/g/z4;->c:[Ljava/lang/StringBuffer;

    aget-object p2, v3, p2

    .line 6
    invoke-virtual {p2, v2}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 7
    sget-object v2, Lc/t/m/g/z4;->d:Ljava/text/FieldPosition;

    invoke-virtual {v0, p0, p1, p2, v2}, Ljava/text/DecimalFormat;->format(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_0
    move-exception p0

    .line 8
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 10
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "%."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "f"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 11
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    aput-object p0, p1, v2

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 12
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bit cannot < 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(DD)Z
    .locals 6

    const-wide v4, 0x3e45798ee2308c3aL    # 1.0E-8

    move-wide v0, p0

    move-wide v2, p2

    .line 13
    invoke-static/range {v0 .. v5}, Lc/t/m/g/z4;->a(DDD)Z

    move-result p0

    return p0
.end method

.method public static a(DDD)Z
    .locals 2

    .line 14
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sub-double/2addr p0, p2

    .line 17
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    cmpg-double p2, p0, p4

    if-gez p2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v1
.end method

.method public static a(FF)Z
    .locals 1

    const v0, 0x322bcc77    # 1.0E-8f

    .line 18
    invoke-static {p0, p1, v0}, Lc/t/m/g/z4;->a(FFF)Z

    move-result p0

    return p0
.end method

.method public static a(FFF)Z
    .locals 2

    .line 19
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sub-float/2addr p0, p1

    .line 22
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, p2

    if-gez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v1
.end method
