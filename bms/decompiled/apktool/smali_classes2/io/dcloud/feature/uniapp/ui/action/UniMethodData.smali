.class public Lio/dcloud/feature/uniapp/ui/action/UniMethodData;
.super Ljava/lang/Object;


# instance fields
.field args:Lcom/alibaba/fastjson/JSONArray;

.field method:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/uniapp/ui/action/UniMethodData;->method:Ljava/lang/String;

    iput-object p2, p0, Lio/dcloud/feature/uniapp/ui/action/UniMethodData;->args:Lcom/alibaba/fastjson/JSONArray;

    return-void
.end method


# virtual methods
.method public getArgs()Lcom/alibaba/fastjson/JSONArray;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/uniapp/ui/action/UniMethodData;->args:Lcom/alibaba/fastjson/JSONArray;

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/uniapp/ui/action/UniMethodData;->method:Ljava/lang/String;

    return-object v0
.end method
