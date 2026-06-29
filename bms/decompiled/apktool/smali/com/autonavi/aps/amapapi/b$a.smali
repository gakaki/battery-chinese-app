.class final Lcom/autonavi/aps/amapapi/b$a;
.super Landroid/content/BroadcastReceiver;
.source "Aps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/aps/amapapi/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/autonavi/aps/amapapi/b;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/b;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1207
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-eqz p1, :cond_7

    if-nez p2, :cond_0

    goto/16 :goto_0

    .line 1219
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 1220
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, "android.net.wifi.SCAN_RESULTS"

    .line 1224
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1225
    iget-object p1, p1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1226
    iget-object p1, p1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/restruct/k;->j()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1231
    :cond_2
    :try_start_1
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1232
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "resultsUpdated"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1233
    iget-object p1, p1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1234
    iget-object p1, p1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/restruct/k;->i()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_3
    return-void

    :cond_4
    :try_start_2
    const-string p2, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 1241
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1242
    iget-object p1, p1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1243
    iget-object p1, p1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/restruct/k;->k()V

    return-void

    :cond_5
    const-string p2, "android.net.wifi.STATE_CHANGE"

    .line 1245
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1247
    iget-object p1, p1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/b$a;->a:Lcom/autonavi/aps/amapapi/b;

    .line 1248
    iget-object p1, p1, Lcom/autonavi/aps/amapapi/b;->c:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/restruct/k;->h()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_6
    return-void

    :catchall_1
    move-exception p1

    const-string p2, "Aps"

    const-string v0, "onReceive"

    .line 1252
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_0
    return-void
.end method
