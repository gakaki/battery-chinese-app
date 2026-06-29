.class Lio/dcloud/invocation/a$a;
.super Lio/dcloud/common/adapter/util/PermissionUtil$Request;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/invocation/a;->a(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/json/JSONArray;

.field final synthetic b:Lio/dcloud/common/DHInterface/IWebview;

.field final synthetic c:[Ljava/lang/String;

.field final synthetic d:Lorg/json/JSONArray;

.field final synthetic e:Lorg/json/JSONArray;

.field final synthetic f:Lorg/json/JSONArray;

.field final synthetic g:Lio/dcloud/invocation/a;


# direct methods
.method constructor <init>(Lio/dcloud/invocation/a;Lorg/json/JSONArray;Lio/dcloud/common/DHInterface/IWebview;[Ljava/lang/String;Lorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/invocation/a$a;->g:Lio/dcloud/invocation/a;

    iput-object p2, p0, Lio/dcloud/invocation/a$a;->a:Lorg/json/JSONArray;

    iput-object p3, p0, Lio/dcloud/invocation/a$a;->b:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p4, p0, Lio/dcloud/invocation/a$a;->c:[Ljava/lang/String;

    iput-object p5, p0, Lio/dcloud/invocation/a$a;->d:Lorg/json/JSONArray;

    iput-object p6, p0, Lio/dcloud/invocation/a$a;->e:Lorg/json/JSONArray;

    iput-object p7, p0, Lio/dcloud/invocation/a$a;->f:Lorg/json/JSONArray;

    .line 1
    invoke-direct {p0}, Lio/dcloud/common/adapter/util/PermissionUtil$Request;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 8

    .line 1
    invoke-static {p1}, Lio/dcloud/common/adapter/util/PermissionUtil;->convertNativePermission(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :try_start_0
    iget-object v0, p0, Lio/dcloud/invocation/a$a;->b:Lio/dcloud/common/DHInterface/IWebview;

    .line 3
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/invocation/a$a;->f:Lorg/json/JSONArray;

    .line 4
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/invocation/a$a;->e:Lorg/json/JSONArray;

    .line 6
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    iget-object v1, p0, Lio/dcloud/invocation/a$a;->g:Lio/dcloud/invocation/a;

    iget-object v2, p0, Lio/dcloud/invocation/a$a;->b:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v3, p0, Lio/dcloud/invocation/a$a;->c:[Ljava/lang/String;

    iget-object v4, p0, Lio/dcloud/invocation/a$a;->d:Lorg/json/JSONArray;

    iget-object v5, p0, Lio/dcloud/invocation/a$a;->a:Lorg/json/JSONArray;

    iget-object v6, p0, Lio/dcloud/invocation/a$a;->e:Lorg/json/JSONArray;

    iget-object v7, p0, Lio/dcloud/invocation/a$a;->f:Lorg/json/JSONArray;

    .line 10
    invoke-static/range {v1 .. v7}, Lio/dcloud/invocation/a;->a(Lio/dcloud/invocation/a;Lio/dcloud/common/DHInterface/IWebview;[Ljava/lang/String;Lorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;)V

    return-void
.end method

.method public onGranted(Ljava/lang/String;)V
    .locals 8

    .line 1
    invoke-static {p1}, Lio/dcloud/common/adapter/util/PermissionUtil;->convertNativePermission(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/invocation/a$a;->a:Lorg/json/JSONArray;

    .line 2
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-object v1, p0, Lio/dcloud/invocation/a$a;->g:Lio/dcloud/invocation/a;

    iget-object v2, p0, Lio/dcloud/invocation/a$a;->b:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v3, p0, Lio/dcloud/invocation/a$a;->c:[Ljava/lang/String;

    iget-object v4, p0, Lio/dcloud/invocation/a$a;->d:Lorg/json/JSONArray;

    iget-object v5, p0, Lio/dcloud/invocation/a$a;->a:Lorg/json/JSONArray;

    iget-object v6, p0, Lio/dcloud/invocation/a$a;->e:Lorg/json/JSONArray;

    iget-object v7, p0, Lio/dcloud/invocation/a$a;->f:Lorg/json/JSONArray;

    .line 3
    invoke-static/range {v1 .. v7}, Lio/dcloud/invocation/a;->a(Lio/dcloud/invocation/a;Lio/dcloud/common/DHInterface/IWebview;[Ljava/lang/String;Lorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;Lorg/json/JSONArray;)V

    return-void
.end method
