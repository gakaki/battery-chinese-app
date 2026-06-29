.class public final enum Lcom/alibaba/ha/adapter/Sampling;
.super Ljava/lang/Enum;
.source "Sampling.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/alibaba/ha/adapter/Sampling;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/alibaba/ha/adapter/Sampling;

.field public static final enum All:Lcom/alibaba/ha/adapter/Sampling;

.field public static final enum OnePercent:Lcom/alibaba/ha/adapter/Sampling;

.field public static final enum OneTenThousandth:Lcom/alibaba/ha/adapter/Sampling;

.field public static final enum OneTenth:Lcom/alibaba/ha/adapter/Sampling;

.field public static final enum OneThousandth:Lcom/alibaba/ha/adapter/Sampling;

.field public static final enum Zero:Lcom/alibaba/ha/adapter/Sampling;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    .line 17
    new-instance v0, Lcom/alibaba/ha/adapter/Sampling;

    const/4 v1, 0x0

    const-string v2, "OneTenth"

    invoke-direct {v0, v2, v1}, Lcom/alibaba/ha/adapter/Sampling;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Sampling;->OneTenth:Lcom/alibaba/ha/adapter/Sampling;

    .line 18
    new-instance v0, Lcom/alibaba/ha/adapter/Sampling;

    const/4 v2, 0x1

    const-string v3, "OnePercent"

    invoke-direct {v0, v3, v2}, Lcom/alibaba/ha/adapter/Sampling;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Sampling;->OnePercent:Lcom/alibaba/ha/adapter/Sampling;

    .line 19
    new-instance v0, Lcom/alibaba/ha/adapter/Sampling;

    const/4 v3, 0x2

    const-string v4, "OneThousandth"

    invoke-direct {v0, v4, v3}, Lcom/alibaba/ha/adapter/Sampling;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Sampling;->OneThousandth:Lcom/alibaba/ha/adapter/Sampling;

    .line 20
    new-instance v0, Lcom/alibaba/ha/adapter/Sampling;

    const/4 v4, 0x3

    const-string v5, "OneTenThousandth"

    invoke-direct {v0, v5, v4}, Lcom/alibaba/ha/adapter/Sampling;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Sampling;->OneTenThousandth:Lcom/alibaba/ha/adapter/Sampling;

    .line 21
    new-instance v0, Lcom/alibaba/ha/adapter/Sampling;

    const/4 v5, 0x4

    const-string v6, "Zero"

    invoke-direct {v0, v6, v5}, Lcom/alibaba/ha/adapter/Sampling;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Sampling;->Zero:Lcom/alibaba/ha/adapter/Sampling;

    .line 22
    new-instance v0, Lcom/alibaba/ha/adapter/Sampling;

    const/4 v6, 0x5

    const-string v7, "All"

    invoke-direct {v0, v7, v6}, Lcom/alibaba/ha/adapter/Sampling;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/ha/adapter/Sampling;->All:Lcom/alibaba/ha/adapter/Sampling;

    const/4 v7, 0x6

    new-array v7, v7, [Lcom/alibaba/ha/adapter/Sampling;

    .line 16
    sget-object v8, Lcom/alibaba/ha/adapter/Sampling;->OneTenth:Lcom/alibaba/ha/adapter/Sampling;

    aput-object v8, v7, v1

    sget-object v1, Lcom/alibaba/ha/adapter/Sampling;->OnePercent:Lcom/alibaba/ha/adapter/Sampling;

    aput-object v1, v7, v2

    sget-object v1, Lcom/alibaba/ha/adapter/Sampling;->OneThousandth:Lcom/alibaba/ha/adapter/Sampling;

    aput-object v1, v7, v3

    sget-object v1, Lcom/alibaba/ha/adapter/Sampling;->OneTenThousandth:Lcom/alibaba/ha/adapter/Sampling;

    aput-object v1, v7, v4

    sget-object v1, Lcom/alibaba/ha/adapter/Sampling;->Zero:Lcom/alibaba/ha/adapter/Sampling;

    aput-object v1, v7, v5

    aput-object v0, v7, v6

    sput-object v7, Lcom/alibaba/ha/adapter/Sampling;->$VALUES:[Lcom/alibaba/ha/adapter/Sampling;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/alibaba/ha/adapter/Sampling;
    .locals 1

    .line 16
    const-class v0, Lcom/alibaba/ha/adapter/Sampling;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/alibaba/ha/adapter/Sampling;

    return-object p0
.end method

.method public static values()[Lcom/alibaba/ha/adapter/Sampling;
    .locals 1

    .line 16
    sget-object v0, Lcom/alibaba/ha/adapter/Sampling;->$VALUES:[Lcom/alibaba/ha/adapter/Sampling;

    invoke-virtual {v0}, [Lcom/alibaba/ha/adapter/Sampling;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/alibaba/ha/adapter/Sampling;

    return-object v0
.end method
