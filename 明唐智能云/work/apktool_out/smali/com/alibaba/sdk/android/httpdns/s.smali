.class public final enum Lcom/alibaba/sdk/android/httpdns/s;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/alibaba/sdk/android/httpdns/s;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic a:[Lcom/alibaba/sdk/android/httpdns/s;

.field public static final enum b:Lcom/alibaba/sdk/android/httpdns/s;

.field public static final enum c:Lcom/alibaba/sdk/android/httpdns/s;

.field public static final enum d:Lcom/alibaba/sdk/android/httpdns/s;

.field public static final enum e:Lcom/alibaba/sdk/android/httpdns/s;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/s;

    const/4 v1, 0x0

    const-string v2, "QUERY_HOST"

    invoke-direct {v0, v2, v1}, Lcom/alibaba/sdk/android/httpdns/s;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/s;->b:Lcom/alibaba/sdk/android/httpdns/s;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/s;

    const/4 v2, 0x1

    const-string v3, "SNIFF_HOST"

    invoke-direct {v0, v3, v2}, Lcom/alibaba/sdk/android/httpdns/s;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/s;->c:Lcom/alibaba/sdk/android/httpdns/s;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/s;

    const/4 v3, 0x2

    const-string v4, "QUERY_SCHEDULE_CENTER"

    invoke-direct {v0, v4, v3}, Lcom/alibaba/sdk/android/httpdns/s;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/s;->d:Lcom/alibaba/sdk/android/httpdns/s;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/s;

    const/4 v4, 0x3

    const-string v5, "SNIFF_SCHEDULE_CENTER"

    invoke-direct {v0, v5, v4}, Lcom/alibaba/sdk/android/httpdns/s;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/sdk/android/httpdns/s;->e:Lcom/alibaba/sdk/android/httpdns/s;

    const/4 v5, 0x4

    new-array v5, v5, [Lcom/alibaba/sdk/android/httpdns/s;

    sget-object v6, Lcom/alibaba/sdk/android/httpdns/s;->b:Lcom/alibaba/sdk/android/httpdns/s;

    aput-object v6, v5, v1

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/s;->c:Lcom/alibaba/sdk/android/httpdns/s;

    aput-object v1, v5, v2

    sget-object v1, Lcom/alibaba/sdk/android/httpdns/s;->d:Lcom/alibaba/sdk/android/httpdns/s;

    aput-object v1, v5, v3

    aput-object v0, v5, v4

    sput-object v5, Lcom/alibaba/sdk/android/httpdns/s;->a:[Lcom/alibaba/sdk/android/httpdns/s;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/s;
    .locals 1

    const-class v0, Lcom/alibaba/sdk/android/httpdns/s;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/alibaba/sdk/android/httpdns/s;

    return-object p0
.end method

.method public static values()[Lcom/alibaba/sdk/android/httpdns/s;
    .locals 1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/s;->a:[Lcom/alibaba/sdk/android/httpdns/s;

    invoke-virtual {v0}, [Lcom/alibaba/sdk/android/httpdns/s;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/alibaba/sdk/android/httpdns/s;

    return-object v0
.end method
