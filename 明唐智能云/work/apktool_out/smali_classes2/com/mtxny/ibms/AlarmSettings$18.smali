.class Lcom/mtxny/ibms/AlarmSettings$18;
.super Ljava/lang/Object;
.source "AlarmSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/AlarmSettings;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/AlarmSettings;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/AlarmSettings;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/mtxny/ibms/AlarmSettings$18;->this$0:Lcom/mtxny/ibms/AlarmSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 223
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/AlarmSettings$18;->this$0:Lcom/mtxny/ibms/AlarmSettings;

    const-class v1, Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "id"

    const/16 v1, 0x9

    .line 224
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 225
    iget-object v0, p0, Lcom/mtxny/ibms/AlarmSettings$18;->this$0:Lcom/mtxny/ibms/AlarmSettings;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/AlarmSettings;->startActivity(Landroid/content/Intent;)V

    .line 226
    iget-object p1, p0, Lcom/mtxny/ibms/AlarmSettings$18;->this$0:Lcom/mtxny/ibms/AlarmSettings;

    invoke-virtual {p1}, Lcom/mtxny/ibms/AlarmSettings;->finish()V

    return-void
.end method
