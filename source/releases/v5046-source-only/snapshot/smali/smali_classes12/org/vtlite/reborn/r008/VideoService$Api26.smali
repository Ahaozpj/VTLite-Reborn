.class final Lorg/vtlite/reborn/r008/VideoService$Api26;
.super Ljava/lang/Object;
.source "VideoService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/vtlite/reborn/r008/VideoService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Api26"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static channel(Landroid/app/NotificationManager;)V
    .registers 5

    .line 28
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "\u0424\u043e\u043d\u043e\u0432\u043e\u0435 \u0432\u0438\u0434\u0435\u043e"

    const/4 v2, 0x2

    const-string v3, "reborn_r008_video"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 29
    return-void
.end method
