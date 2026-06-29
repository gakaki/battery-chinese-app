.class public final enum Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;
.super Ljava/lang/Enum;
.source "AMSDevReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/alibaba/sdk/android/utils/AMSDevReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AMSReportStatusEnum"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

.field public static final enum REPORTED:Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

.field public static final enum UNREPORTED:Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 79
    new-instance v0, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    const/4 v1, 0x0

    const-string v2, "UNREPORTED"

    invoke-direct {v0, v2, v1}, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;->UNREPORTED:Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    .line 80
    new-instance v0, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    const/4 v2, 0x1

    const-string v3, "REPORTED"

    invoke-direct {v0, v3, v2}, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;->REPORTED:Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    .line 78
    sget-object v4, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;->UNREPORTED:Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    aput-object v4, v3, v1

    aput-object v0, v3, v2

    sput-object v3, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;->$VALUES:[Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;
    .locals 1

    .line 78
    const-class v0, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    return-object p0
.end method

.method public static values()[Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;
    .locals 1

    .line 78
    sget-object v0, Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;->$VALUES:[Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    invoke-virtual {v0}, [Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/alibaba/sdk/android/utils/AMSDevReporter$AMSReportStatusEnum;

    return-object v0
.end method
