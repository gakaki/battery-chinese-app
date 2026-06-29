.class public Lcom/taobao/accs/utl/i;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Lcom/taobao/accs/utl/k$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/accs/utl/i$a;,
        Lcom/taobao/accs/utl/i$c;,
        Lcom/taobao/accs/utl/i$b;
    }
.end annotation


# instance fields
.field private a:[Lcom/taobao/accs/utl/i$c;

.field private final b:I

.field private c:[Ljava/lang/String;

.field private d:[J

.field private e:I


# direct methods
.method private constructor <init>()V
    .locals 6

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    .line 36
    iput v0, p0, Lcom/taobao/accs/utl/i;->b:I

    new-array v1, v0, [Ljava/lang/String;

    .line 37
    iput-object v1, p0, Lcom/taobao/accs/utl/i;->c:[Ljava/lang/String;

    new-array v1, v0, [J

    .line 38
    iput-object v1, p0, Lcom/taobao/accs/utl/i;->d:[J

    const/4 v1, 0x0

    .line 39
    iput v1, p0, Lcom/taobao/accs/utl/i;->e:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 19
    iget-object v3, p0, Lcom/taobao/accs/utl/i;->c:[Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v4, v3, v2

    .line 20
    iget-object v3, p0, Lcom/taobao/accs/utl/i;->d:[J

    const-wide/16 v4, 0x0

    aput-wide v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/taobao/accs/utl/i$c;

    .line 22
    new-instance v2, Lcom/taobao/accs/utl/i$a;

    const-string v3, "send msg time out"

    invoke-direct {v2, v3}, Lcom/taobao/accs/utl/i$a;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    new-instance v1, Lcom/taobao/accs/utl/i$a;

    const-string v2, "errorCode::"

    invoke-direct {v1, v2}, Lcom/taobao/accs/utl/i$a;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    new-instance v2, Lcom/taobao/accs/utl/i$a;

    const-string v3, "errorId::"

    invoke-direct {v2, v3}, Lcom/taobao/accs/utl/i$a;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x3

    new-instance v2, Lcom/taobao/accs/utl/i$a;

    const-string v3, "TNET_JNI_ERR_LOAD_SO_FAIL"

    invoke-direct {v2, v3}, Lcom/taobao/accs/utl/i$a;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/taobao/accs/utl/i;->a:[Lcom/taobao/accs/utl/i$c;

    return-void
.end method

.method synthetic constructor <init>(Lcom/taobao/accs/utl/j;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Lcom/taobao/accs/utl/i;-><init>()V

    return-void
.end method

.method public static a()Lcom/taobao/accs/utl/i;
    .locals 1

    .line 14
    invoke-static {}, Lcom/taobao/accs/utl/i$b;->a()Lcom/taobao/accs/utl/i;

    move-result-object v0

    return-object v0
.end method

.method private a(Ljava/lang/String;[Lcom/taobao/accs/utl/i$c;)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 60
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_1

    .line 61
    aget-object v2, p2, v1

    invoke-interface {v2, p1}, Lcom/taobao/accs/utl/i$c;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private b(Ljava/lang/String;)V
    .locals 5

    .line 53
    iget v0, p0, Lcom/taobao/accs/utl/i;->e:I

    rem-int/lit8 v0, v0, 0x5

    .line 54
    iget-object v1, p0, Lcom/taobao/accs/utl/i;->c:[Ljava/lang/String;

    aput-object p1, v1, v0

    .line 55
    iget-object p1, p0, Lcom/taobao/accs/utl/i;->d:[J

    .line 1069
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    .line 55
    aput-wide v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    .line 56
    iput v0, p0, Lcom/taobao/accs/utl/i;->e:I

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 1

    .line 44
    :try_start_0
    iget-object v0, p0, Lcom/taobao/accs/utl/i;->a:[Lcom/taobao/accs/utl/i$c;

    invoke-direct {p0, p1, v0}, Lcom/taobao/accs/utl/i;->a(Ljava/lang/String;[Lcom/taobao/accs/utl/i$c;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 45
    invoke-direct {p0, p1}, Lcom/taobao/accs/utl/i;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 48
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 9

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2069
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    .line 74
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    :try_start_0
    iget v2, p0, Lcom/taobao/accs/utl/i;->e:I

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x5

    rem-int/2addr v2, v3

    add-int/2addr v2, v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    sub-int v5, v2, v4

    .line 78
    rem-int/2addr v5, v3

    .line 79
    iget-object v6, p0, Lcom/taobao/accs/utl/i;->c:[Ljava/lang/String;

    aget-object v6, v6, v5

    if-eqz v6, :cond_0

    .line 80
    iget-object v6, p0, Lcom/taobao/accs/utl/i;->d:[J

    aget-wide v7, v6, v5

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/taobao/accs/utl/i;->c:[Ljava/lang/String;

    aget-object v5, v6, v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 86
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 88
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
