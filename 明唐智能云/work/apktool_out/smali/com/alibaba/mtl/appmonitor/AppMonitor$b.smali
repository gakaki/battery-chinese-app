.class final enum Lcom/alibaba/mtl/appmonitor/AppMonitor$b;
.super Ljava/lang/Enum;
.source "AppMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/mtl/appmonitor/AppMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/alibaba/mtl/appmonitor/AppMonitor$b;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic a:[Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

.field public static final enum b:Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

.field public static final enum c:Lcom/alibaba/mtl/appmonitor/AppMonitor$b;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1418
    new-instance v0, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    const/4 v1, 0x0

    const-string v2, "Local"

    invoke-direct {v0, v2, v1}, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;->b:Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    new-instance v0, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    const/4 v2, 0x1

    const-string v3, "Service"

    invoke-direct {v0, v3, v2}, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;->c:Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    .line 1417
    sget-object v4, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;->b:Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    aput-object v4, v3, v1

    aput-object v0, v3, v2

    sput-object v3, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;->a:[Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1417
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/alibaba/mtl/appmonitor/AppMonitor$b;
    .locals 1

    .line 1417
    const-class v0, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    return-object p0
.end method

.method public static values()[Lcom/alibaba/mtl/appmonitor/AppMonitor$b;
    .locals 1

    .line 1417
    sget-object v0, Lcom/alibaba/mtl/appmonitor/AppMonitor$b;->a:[Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    invoke-virtual {v0}, [Lcom/alibaba/mtl/appmonitor/AppMonitor$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/alibaba/mtl/appmonitor/AppMonitor$b;

    return-object v0
.end method
