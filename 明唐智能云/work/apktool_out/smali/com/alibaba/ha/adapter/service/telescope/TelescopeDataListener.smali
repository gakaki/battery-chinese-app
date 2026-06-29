.class public Lcom/alibaba/ha/adapter/service/telescope/TelescopeDataListener;
.super Ljava/lang/Object;
.source "TelescopeDataListener.java"

# interfaces
.implements Lcom/ali/telescope/interfaces/TelescopeEventData;


# instance fields
.field public module:Ljava/lang/String;

.field public tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "EVENT_TRACE"

    .line 20
    iput-object v0, p0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeDataListener;->module:Ljava/lang/String;

    const-string v0, "TELESCOPE"

    .line 21
    iput-object v0, p0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeDataListener;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onListener(JLjava/lang/String;ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p6, :cond_0

    .line 25
    instance-of p1, p6, Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 26
    check-cast p6, Ljava/lang/String;

    .line 27
    iget-object p1, p0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeDataListener;->module:Ljava/lang/String;

    iget-object p2, p0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeDataListener;->tag:Ljava/lang/String;

    invoke-static {p1, p2, p6}, Lcom/alibaba/ha/adapter/service/tlog/TLogService;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
