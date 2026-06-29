.class Lcom/mtxny/ibms/Login_Activity$1;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Login_Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$1;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    const-string p1, "rememberPwd"

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    .line 165
    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitBoolean(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 167
    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitBoolean(Ljava/lang/String;Z)V

    :goto_0
    return-void
.end method
