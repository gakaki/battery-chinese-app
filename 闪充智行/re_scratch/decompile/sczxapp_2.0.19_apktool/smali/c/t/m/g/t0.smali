.class public Lc/t/m/g/t0;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/t0$a;
    }
.end annotation


# static fields
.field public static final e:[I


# instance fields
.field public final a:[B

.field public b:[Lc/t/m/g/t0$a;

.field public c:[B

.field public d:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xa

    .line 1
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lc/t/m/g/t0;->e:[I

    return-void

    :array_0
    .array-data 4
        0x1f
        0x71
        0xef
        0x18d
        0x1b7
        0x22d
        0x26b
        0x305
        0x355
        0x3d1
    .end array-data
.end method

.method public constructor <init>(II)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    new-array v1, v0, [B

    iput-object v1, p0, Lc/t/m/g/t0;->a:[B

    const/4 v1, 0x1

    .line 17
    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    sget-object v1, Lc/t/m/g/t0;->e:[I

    array-length v1, v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 18
    new-array p2, p2, [Lc/t/m/g/t0$a;

    iput-object p2, p0, Lc/t/m/g/t0;->b:[Lc/t/m/g/t0$a;

    .line 19
    :goto_0
    iget-object p2, p0, Lc/t/m/g/t0;->b:[Lc/t/m/g/t0$a;

    array-length v1, p2

    if-ge v0, v1, :cond_0

    .line 20
    new-instance v1, Lc/t/m/g/t0$a;

    mul-int/lit8 v2, p1, 0x8

    sget-object v3, Lc/t/m/g/t0;->e:[I

    aget v3, v3, v0

    invoke-direct {v1, v2, v3}, Lc/t/m/g/t0$a;-><init>(II)V

    aput-object v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 22
    :cond_0
    new-array p1, p1, [B

    iput-object p1, p0, Lc/t/m/g/t0;->c:[B

    .line 23
    new-instance p1, Ljava/util/LinkedHashSet;

    const/16 p2, 0x96

    invoke-direct {p1, p2}, Ljava/util/LinkedHashSet;-><init>(I)V

    iput-object p1, p0, Lc/t/m/g/t0;->d:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 7

    .line 11
    iget-object v0, p0, Lc/t/m/g/t0;->a:[B

    monitor-enter v0

    .line 12
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/t0;->b:[Lc/t/m/g/t0$a;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 13
    invoke-virtual {v4, p1}, Lc/t/m/g/t0$a;->a(Ljava/lang/String;)I

    move-result v4

    .line 14
    iget-object v5, p0, Lc/t/m/g/t0;->c:[B

    const/4 v6, 0x1

    invoke-static {v5, v4, v6}, Lc/t/m/g/t3;->a([BIZ)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 17
    :cond_0
    iget-object v1, p0, Lc/t/m/g/t0;->d:Ljava/util/LinkedHashSet;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 18
    iget-object p1, p0, Lc/t/m/g/t0;->d:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->size()I

    move-result p1

    const/16 v1, 0x96

    if-le p1, v1, :cond_1

    .line 20
    iget-object v1, p0, Lc/t/m/g/t0;->d:Ljava/util/LinkedHashSet;

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 21
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x78

    if-le p1, v2, :cond_1

    .line 22
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 23
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    .line 27
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a([B)V
    .locals 4

    .line 1
    iget-object v0, p0, Lc/t/m/g/t0;->a:[B

    monitor-enter v0

    if-eqz p1, :cond_0

    .line 3
    :try_start_0
    array-length v1, p1

    iget-object v2, p0, Lc/t/m/g/t0;->c:[B

    array-length v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 4
    iget-object v2, p0, Lc/t/m/g/t0;->c:[B

    const/4 v3, 0x0

    invoke-static {p1, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 5
    iget-object p1, p0, Lc/t/m/g/t0;->d:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->clear()V

    .line 7
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a()[B
    .locals 2

    .line 8
    iget-object v0, p0, Lc/t/m/g/t0;->a:[B

    monitor-enter v0

    .line 9
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/t0;->c:[B

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 10
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public b(Ljava/lang/String;)Z
    .locals 8

    .line 1
    iget-object v0, p0, Lc/t/m/g/t0;->a:[B

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 3
    :try_start_0
    monitor-exit v0

    return v1

    .line 5
    :cond_0
    iget-object v2, p0, Lc/t/m/g/t0;->d:Ljava/util/LinkedHashSet;

    invoke-virtual {v2, p1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 6
    monitor-exit v0

    return v3

    .line 8
    :cond_1
    iget-object v2, p0, Lc/t/m/g/t0;->b:[Lc/t/m/g/t0$a;

    array-length v4, v2

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v2, v5

    .line 9
    invoke-virtual {v6, p1}, Lc/t/m/g/t0$a;->a(Ljava/lang/String;)I

    move-result v6

    .line 10
    iget-object v7, p0, Lc/t/m/g/t0;->c:[B

    invoke-static {v7, v6}, Lc/t/m/g/t3;->a([BI)Z

    move-result v6

    if-nez v6, :cond_2

    .line 11
    monitor-exit v0

    return v1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 14
    :cond_3
    monitor-exit v0

    return v3

    :catchall_0
    move-exception p1

    .line 15
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
