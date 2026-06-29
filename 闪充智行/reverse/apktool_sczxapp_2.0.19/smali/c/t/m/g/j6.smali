.class public Lc/t/m/g/j6;
.super Landroid/bluetooth/le/ScanCallback;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/j6$a;
    }
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Landroid/bluetooth/BluetoothManager;

.field public c:Landroid/bluetooth/BluetoothAdapter;

.field public d:Landroid/bluetooth/le/BluetoothLeScanner;

.field public e:Landroid/bluetooth/le/ScanSettings;

.field public f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanFilter;",
            ">;"
        }
    .end annotation
.end field

.field public g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/t/m/g/d7;",
            ">;"
        }
    .end annotation
.end field

.field public h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/t/m/g/d7;",
            ">;"
        }
    .end annotation
.end field

.field public i:[Ljava/lang/String;

.field public j:Z

.field public k:Lc/t/m/g/j6$a;

.field public l:Landroid/os/HandlerThread;

.field public m:J

.field public final n:[B


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    const-wide/16 v0, 0x0

    .line 2
    iput-wide v0, p0, Lc/t/m/g/j6;->m:J

    const/4 v0, 0x0

    .line 5
    new-array v1, v0, [B

    iput-object v1, p0, Lc/t/m/g/j6;->n:[B

    .line 7
    iput-object p1, p0, Lc/t/m/g/j6;->a:Landroid/content/Context;

    .line 8
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lc/t/m/g/j6;->g:Ljava/util/List;

    .line 9
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lc/t/m/g/j6;->h:Ljava/util/List;

    .line 10
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "hh"

    const-string v2, "TxBluetoothProvider fun_d"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string v1, "AB8190D5-D11E-4941-ACC4-42F30510B408,FDA50693-A4E2-4FB1-AFCF-C6EB07647825"

    const-string v2, ","

    .line 11
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lc/t/m/g/j6;->i:[Ljava/lang/String;

    .line 12
    const-string v1, "bluetooth"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothManager;

    iput-object p1, p0, Lc/t/m/g/j6;->b:Landroid/bluetooth/BluetoothManager;

    .line 13
    new-instance p1, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {p1}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    const/4 v1, 0x1

    .line 14
    invoke-virtual {p1, v1}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p1

    .line 15
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/j6;->e:Landroid/bluetooth/le/ScanSettings;

    .line 16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lc/t/m/g/j6;->f:Ljava/util/List;

    .line 17
    iget-object p1, p0, Lc/t/m/g/j6;->i:[Ljava/lang/String;

    array-length v1, p1

    :goto_0
    if-ge v0, v1, :cond_1

    aget-object v2, p1, v0

    .line 18
    iget-object v3, p0, Lc/t/m/g/j6;->f:Ljava/util/List;

    invoke-virtual {p0, v2}, Lc/t/m/g/j6;->b(Ljava/lang/String;)Landroid/bluetooth/le/ScanFilter;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static synthetic a(Lc/t/m/g/j6;)Landroid/bluetooth/BluetoothAdapter;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/j6;->c:Landroid/bluetooth/BluetoothAdapter;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/j6;Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/BluetoothAdapter;
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/j6;->c:Landroid/bluetooth/BluetoothAdapter;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/j6;Landroid/bluetooth/le/BluetoothLeScanner;)Landroid/bluetooth/le/BluetoothLeScanner;
    .locals 0

    .line 3
    iput-object p1, p0, Lc/t/m/g/j6;->d:Landroid/bluetooth/le/BluetoothLeScanner;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/j6;Landroid/bluetooth/le/ScanResult;)V
    .locals 0

    .line 4
    invoke-virtual {p0, p1}, Lc/t/m/g/j6;->a(Landroid/bluetooth/le/ScanResult;)V

    return-void
.end method

.method public static synthetic b(Lc/t/m/g/j6;)Landroid/bluetooth/BluetoothManager;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/j6;->b:Landroid/bluetooth/BluetoothManager;

    return-object p0
.end method

.method public static synthetic c(Lc/t/m/g/j6;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/j6;->c()I

    move-result p0

    return p0
.end method

.method public static synthetic d(Lc/t/m/g/j6;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/j6;->j:Z

    return p0
.end method

.method public static synthetic e(Lc/t/m/g/j6;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/j6;->d()V

    return-void
.end method


# virtual methods
.method public a()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lc/t/m/g/d7;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lc/t/m/g/j6;->g:Ljava/util/List;

    monitor-enter v0

    .line 34
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/j6;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 35
    iget-object v2, p0, Lc/t/m/g/j6;->h:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 36
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 37
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/d7;

    .line 39
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2}, Lc/t/m/g/d7;->e()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1388

    cmp-long v7, v3, v5

    if-gtz v7, :cond_0

    .line 41
    iget-object v3, p0, Lc/t/m/g/j6;->h:Ljava/util/List;

    invoke-virtual {v2}, Lc/t/m/g/d7;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/d7;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 44
    :cond_1
    iget-object v1, p0, Lc/t/m/g/j6;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 45
    iget-object v1, p0, Lc/t/m/g/j6;->h:Ljava/util/List;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 46
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public a(DD)V
    .locals 7

    .line 20
    iget-object v0, p0, Lc/t/m/g/j6;->n:[B

    monitor-enter v0

    .line 21
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/j6;->k:Lc/t/m/g/j6$a;

    if-eqz v1, :cond_1

    .line 23
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lc/t/m/g/j6;->m:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2710

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    .line 25
    monitor-exit v0

    return-void

    .line 27
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lc/t/m/g/j6;->m:J

    .line 28
    invoke-virtual {v1, p1, p2, p3, p4}, Lc/t/m/g/j6$a;->a(DD)V

    .line 29
    iget-object p1, p0, Lc/t/m/g/j6;->k:Lc/t/m/g/j6$a;

    const p2, 0x182bc

    invoke-static {p1, p2}, Lc/t/m/g/n4;->b(Landroid/os/Handler;I)Z

    .line 31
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

.method public final a(Landroid/bluetooth/le/ScanResult;)V
    .locals 4

    if-nez p1, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    .line 48
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getRssi()I

    move-result v1

    .line 49
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/le/ScanRecord;->getBytes()[B

    move-result-object p1

    if-eqz p1, :cond_2

    .line 60
    array-length v2, p1

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_1

    goto :goto_0

    .line 63
    :cond_1
    invoke-static {v0, v1, p1}, Lc/t/m/g/d7;->a(Landroid/bluetooth/BluetoothDevice;I[B)Lc/t/m/g/d7;

    move-result-object p1

    .line 64
    invoke-virtual {p0, p1}, Lc/t/m/g/j6;->a(Lc/t/m/g/d7;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method public a(Landroid/os/Handler;)V
    .locals 3

    .line 5
    iget-object v0, p0, Lc/t/m/g/j6;->n:[B

    monitor-enter v0

    .line 6
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "TxBluetoothProvider"

    const-string v2, "ble provider startup"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_0
    iget-object v1, p0, Lc/t/m/g/j6;->k:Lc/t/m/g/j6$a;

    if-nez v1, :cond_4

    if-eqz p1, :cond_2

    .line 8
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 9
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "TxBluetoothProvider"

    const-string v2, "ble handler create on other thread"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_1
    new-instance v1, Lc/t/m/g/j6$a;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Lc/t/m/g/j6$a;-><init>(Lc/t/m/g/j6;Landroid/os/Looper;)V

    iput-object v1, p0, Lc/t/m/g/j6;->k:Lc/t/m/g/j6$a;

    goto :goto_0

    .line 12
    :cond_2
    new-instance p1, Landroid/os/HandlerThread;

    const-string v1, "thread-bleloc"

    invoke-direct {p1, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lc/t/m/g/j6;->l:Landroid/os/HandlerThread;

    .line 13
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 14
    iget-object p1, p0, Lc/t/m/g/j6;->l:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    .line 15
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "TxBluetoothProvider"

    const-string v2, "ble handler create on thread-bleloc thread"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    :cond_3
    new-instance v1, Lc/t/m/g/j6$a;

    invoke-direct {v1, p0, p1}, Lc/t/m/g/j6$a;-><init>(Lc/t/m/g/j6;Landroid/os/Looper;)V

    iput-object v1, p0, Lc/t/m/g/j6;->k:Lc/t/m/g/j6$a;

    .line 19
    :cond_4
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final a(Lc/t/m/g/d7;)V
    .locals 2

    .line 65
    iget-object v0, p0, Lc/t/m/g/j6;->g:Ljava/util/List;

    monitor-enter v0

    if-eqz p1, :cond_0

    .line 67
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/j6;->g:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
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

.method public final a(Ljava/lang/String;)[B
    .locals 7

    .line 70
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 71
    div-int/lit8 v1, v0, 0x2

    new-array v1, v1, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 73
    div-int/lit8 v3, v2, 0x2

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    add-int/lit8 v6, v2, 0x1

    .line 74
    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    add-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public final b(Ljava/lang/String;)Landroid/bluetooth/le/ScanFilter;
    .locals 5

    const/16 v0, 0x17

    .line 11
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    .line 14
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    const-string v2, "-"

    const-string v3, ""

    .line 17
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/t/m/g/j6;->a(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v2, 0x2

    const/16 v3, 0x10

    const/4 v4, 0x0

    invoke-static {p1, v4, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 20
    new-instance p1, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {p1}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    const/16 v2, 0x4c

    invoke-virtual {p1, v2, v1, v0}, Landroid/bluetooth/le/ScanFilter$Builder;->setManufacturerData(I[B[B)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object p1

    return-object p1

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public b()V
    .locals 3

    .line 2
    iget-object v0, p0, Lc/t/m/g/j6;->n:[B

    monitor-enter v0

    .line 3
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/j6;->k:Lc/t/m/g/j6$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 4
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 5
    iput-object v2, p0, Lc/t/m/g/j6;->k:Lc/t/m/g/j6$a;

    .line 7
    :cond_0
    iget-object v1, p0, Lc/t/m/g/j6;->l:Landroid/os/HandlerThread;

    if-eqz v1, :cond_1

    .line 8
    iput-object v2, p0, Lc/t/m/g/j6;->l:Landroid/os/HandlerThread;

    .line 10
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final c()I
    .locals 4

    const/4 v0, -0x3

    .line 2
    :try_start_0
    iget-boolean v1, p0, Lc/t/m/g/j6;->j:Z

    if-eqz v1, :cond_0

    return v0

    .line 5
    :cond_0
    iget-object v1, p0, Lc/t/m/g/j6;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.bluetooth_le"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, -0x1

    return v0

    .line 8
    :cond_1
    iget-object v1, p0, Lc/t/m/g/j6;->c:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/t/m/g/j6;->d:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v1, :cond_2

    .line 9
    iget-object v2, p0, Lc/t/m/g/j6;->f:Ljava/util/List;

    iget-object v3, p0, Lc/t/m/g/j6;->e:Landroid/bluetooth/le/ScanSettings;

    invoke-virtual {v1, v2, v3, p0}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    const/4 v1, 0x1

    .line 10
    iput-boolean v1, p0, Lc/t/m/g/j6;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    return v0

    :cond_2
    const/4 v0, -0x2

    :catchall_0
    return v0
.end method

.method public final d()V
    .locals 3

    .line 2
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/j6;->n:[B

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 3
    :try_start_1
    iget-object v1, p0, Lc/t/m/g/j6;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.bluetooth_le"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4
    monitor-exit v0

    return-void

    .line 6
    :cond_0
    iget-object v1, p0, Lc/t/m/g/j6;->d:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v1, :cond_1

    .line 7
    invoke-virtual {v1, p0}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    :cond_1
    const/4 v1, 0x0

    .line 9
    iput-object v1, p0, Lc/t/m/g/j6;->c:Landroid/bluetooth/BluetoothAdapter;

    .line 10
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v0, 0x0

    .line 11
    :try_start_2
    iput-boolean v0, p0, Lc/t/m/g/j6;->j:Z

    .line 12
    iget-object v0, p0, Lc/t/m/g/j6;->g:Ljava/util/List;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 13
    :try_start_3
    iget-object v1, p0, Lc/t/m/g/j6;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 14
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_1
    move-exception v1

    .line 15
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    return-void
.end method

.method public onBatchScanResults(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanResult;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public onScanFailed(I)V
    .locals 0

    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lc/t/m/g/j6;->k:Lc/t/m/g/j6$a;

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {p1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const v1, 0x182bb

    .line 4
    iput v1, v0, Landroid/os/Message;->what:I

    .line 5
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 6
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method
