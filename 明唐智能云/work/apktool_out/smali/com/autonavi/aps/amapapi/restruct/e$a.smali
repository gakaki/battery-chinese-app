.class final Lcom/autonavi/aps/amapapi/restruct/e$a;
.super Landroid/telephony/TelephonyManager$CellInfoCallback;
.source "CgiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/aps/amapapi/restruct/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/autonavi/aps/amapapi/restruct/e;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/restruct/e;)V
    .locals 0

    .line 526
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$a;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-direct {p0}, Landroid/telephony/TelephonyManager$CellInfoCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCellInfo(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    .line 531
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e$a;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    return-void

    .line 534
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$a;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    .line 535
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$a;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->c(Lcom/autonavi/aps/amapapi/restruct/e;)Landroid/telephony/CellLocation;

    move-result-object v0

    .line 536
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$a;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1, v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;Landroid/telephony/CellLocation;)V

    .line 537
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$a;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Ljava/util/List;)V

    .line 538
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$a;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;J)J
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "Cgi"

    const-string v1, "cellInfo"

    .line 542
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    .line 540
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$a;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {p1}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    return-void
.end method
