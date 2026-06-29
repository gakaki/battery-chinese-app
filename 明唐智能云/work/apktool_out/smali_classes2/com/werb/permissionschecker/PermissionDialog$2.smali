.class Lcom/werb/permissionschecker/PermissionDialog$2;
.super Ljava/lang/Object;
.source "PermissionDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/werb/permissionschecker/PermissionDialog;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/werb/permissionschecker/PermissionDialog;


# direct methods
.method constructor <init>(Lcom/werb/permissionschecker/PermissionDialog;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/werb/permissionschecker/PermissionDialog$2;->this$0:Lcom/werb/permissionschecker/PermissionDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 65
    iget-object p1, p0, Lcom/werb/permissionschecker/PermissionDialog$2;->this$0:Lcom/werb/permissionschecker/PermissionDialog;

    invoke-static {p1}, Lcom/werb/permissionschecker/PermissionDialog;->access$000(Lcom/werb/permissionschecker/PermissionDialog;)V

    return-void
.end method
