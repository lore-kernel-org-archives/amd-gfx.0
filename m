Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD74606A31F
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmSMTg/l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94B6210F1F6;
	Fri, 25 Dec 2026 09:34:06 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D13510E11E
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 07:21:18 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce146f2b8f9so1355336a12.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 23:21:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798096878; cv=none;
 d=google.com; s=arc-20260327;
 b=Ks06l57qGUOg8crpx/GidNFjMWkKvjt1kQXxZ9MRox1WdWOdNx6sxuEQrY9ntg6xrG
 w4nCA91u+7ZCwQBcfcK9r+QlSfK5+lkHxJzPoJsDeAhZcITDv2B9lE6JmSN9Mk+6CcXn
 p+MsX1zNfIEDWNZC2M2m/dhtK92dpWeFgOdNjCETnWfk4AT6FtR96oFhn0YhFMIq6cHG
 ezVXBzXbTTm0Mc+BpsVAHRCantO5rEmmiMu7mDQ9DBJtk9j7iC8oEBrSUKoCVRtrkXi7
 CwkDlEQOClAd0V/U8Di7RcixH6x3B9J4TFOSBWk+PXh6TBQtHmEzTItZbJVFamDv2tyk
 9T2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=c8HZoqD1sUeS/WxA29llWtohs94lROOEwSoYJ2c0I/Q=;
 fh=vpKiHyaBv645mtKJD6iV39wRTIPODFJ86QBOgNP6BuY=;
 b=C81qidXKCHwJ+PyjZDrwHRHujnfaD3sb7NluTf81ZxtP0GF9mMCSiQvfp77Wa2iX/S
 Y8YqF/KUC4GJxt1mzJdgrB/Pg3SYV1LXnYLA0b9zPd/GneKkTnTscaqg3Xc2ljekaIoL
 g5nznvw2Dogsxk5X0g5ycpxVrbS/3/ntK8VzfDaqqJqXPRGaKXguGzWnIp1ya15jNOO4
 BX9w3i2j9G37D9c+ngQC9UeaSRbGOAvJG8MYFF5zlTCFVCsyAf0yzGzfpN3qx1GVSl0I
 LV50DAPkPOH3jTVVpKb8SaHvfAKXahvbrkz8RT+q8bBLvsSflD+zPFDevc1RckesIlna
 P3gg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798096878; x=1798701678; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c8HZoqD1sUeS/WxA29llWtohs94lROOEwSoYJ2c0I/Q=;
 b=HmSMTg/lneNC5RxCtEQWBEp6Hj+Z/hfS50x4GZDYycEEbo5upJzbO+bUUeznQVnOgE
 qO3DM5rxWHHmeRC/2IqrC5bktV2taC1knkDXSBerjDWigb3jyDMTYRILoOuewfn66k7m
 wR8S/eG/HObbTp3lWYtEjwM+KqYwun4JJP2Fs9H1g3yYiIA6UFwfLVD/qbAhyaeRxvTI
 sLalXfbKtZYmAYwi7JbmY2qEoTpYsGu41pqzmPs7O8JV19Zu8yQqFa+WBcDpEqNdgCYN
 Fwk45xbdtdB0RMlJvN2HmiomQvmybp2pnaRjFWIEmnSMV0SLTQ/S3M0uf1lq9fyHn049
 V4UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798096878; x=1798701678;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=c8HZoqD1sUeS/WxA29llWtohs94lROOEwSoYJ2c0I/Q=;
 b=EqL38oCd+64ZlFH+eVTpM1iwgXci8NPXJLxAHAkarozfzlDHLOvyd4374oEhFszql+
 7wa1I52IXfdqgpyK3CIZ1TnRMwtYkf9DAQHJYkL+V0W65gCi55WbeuX2WmRNzqP5IH14
 P3Ew1ijsO/6fqnA2LiGGm4U7PpH0bWZW1Fd1KnZKKx+KPNqojuoVg0MMWyOtrLCiTzI4
 nASEbinHHmTm/p5CoAy4B6vCD4icIkzDutVu08vAS0RS84V7FSqrwEivzS8ISCCfbVxB
 j3HZg02qTiJYpKkp4tQKc0H38M4zmHYyJxE5mCriHHsH3lOOr9ugX7x7dGAVI4uVtw1y
 F80g==
X-Gm-Message-State: AB4q+uEmuNKJ2Bm4qyzHDZmiX9FnDOJKHBaDooAuR3gEFIDazrdCGUor
 Jgtiwxqw3YzDKJY+yKd149DXPKDie78zW3u6IbP9HQZ7YEr/rQ7wfIWqRe16fcpLJFWrNZvrkdG
 tpiSqw/0IFcKFmUd5MU8a6yMz+QVtP+QXYKonpo4O6QkCqfE=
X-Gm-Gg: AZFdTZfIDCuLorcUV8yc0mAftTj/9bGrtcNNk9WGVbk6R1ErhM2/Yv+SgjqzWE33Ooy
 jF0kjPNoC+IFfN7cqU1fQnOqtvI0Jn7FVhKjyjgfswqauqFPOmBCz9Tefbi5Dfy3KFia9GkVCrK
 fsjKjym+wP/fRB2CasvzvLA/IO33q5VbDVjA4cAs7z6PQxURzDwtUzf6w27I1Sa/+ZDFDXEKaRC
 tuVRw62CI6n8l1ZMpkgJZ/LEQUfD5pgWzcGeh/LCIWOxS37d4luQ5ygWWm49Q/yIS/bJnSbH5TW
 we6VeiY7PdjSWjz3Ece2XVTqDy/a8Q7YdH8hjRJx7y8Qw0qkFIQNjkZhmY60+qn28C5G6SGfygZ
 bjb8GjWWmiieVOGWMge3iZMme72QPlJxvG93+5Mb+yRiYUy6U02YiprsgwTjHjC3ajyTUYs5EQ1
 2YigC3/deS9i0Xe3TF
X-Received: by 2002:a17:90b:35c8:b0:3bb:ce1e:62cd with SMTP id
 98e67ed59e1d1-3bbce1e63e7mr5790784a91.67.1798096877913; Wed, 23 Dec 2026
 23:21:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: kittener White <xkittener@gmail.com>
Date: Thu, 24 Dec 2026 15:21:05 +0800
X-Gm-Features: Aa3M54qNUvTzKGkxqgIi5DdnRt50Ijpby06_wqi4zzh4Z36erseJV3aj0VrUeh8
Message-ID: <CA+cu=Hmqz7H0Dwau2KGOqrhTE+5JRVS7gj-mDf21Lq5dpxwRfg@mail.gmail.com>
Subject: [BUG] drm/amdgpu: oversized GEM_CREATE reaches >INT_MAX kvcalloc
 warning in ttm_sg_tt_init
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: multipart/alternative; boundary="000000000000ae08ad06635c0d05"
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ae08ad06635c0d05
Content-Type: text/plain; charset="UTF-8"

Reporter: Kaiyu Xie

Affected version:
- Reproduced on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.
- Hardware: AMD Radeon AI PRO R9700, gfx1201.
- The complete trigger has not yet been rerun on Linux v7.4.

Summary:
An oversized AMDGPU_GEM_CREATE bo_size reaches ttm_sg_tt_init(), which
attempts an allocation larger than INT_MAX and triggers the warning in
__kvmalloc_node_noprof(). The allocation subsequently fails and TTM reports
a page-table allocation failure.

Observed trace:
    WARNING: mm/slub.c:6765 at __kvmalloc_node_noprof+0x598/0x7f0
    ttm_sg_tt_init+0x27a/0x400 [ttm]
    amdgpu_ttm_tt_create+0x2bb/0x3a0 [amdgpu]
    ttm_tt_create+0x1b9/0x3c0 [ttm]
    ttm_bo_handle_move_mem+0x481/0x610 [ttm]
    ttm_bo_validate+0x263/0x4d0 [ttm]
    ttm_bo_init_reserved+0x407/0x520 [ttm]
    amdgpu_bo_create+0x89c/0x1330 [amdgpu]
    amdgpu_bo_create_user+0xe9/0x180 [amdgpu]
    amdgpu_gem_create_ioctl+0x542/0xc00 [amdgpu]
    ...
    [TTM] Failed allocating page table

Expected behavior:
An unreasonably large user-requested BO should be rejected cleanly, or fail
with an ordinary allocation error, without reaching the >INT_MAX kvmalloc
warning.

Actual behavior:
The request reaches the allocator warning before failing with ENOMEM.

Impact:
This report is limited to the observed oversized-allocation WARNING and
failed BO creation. No memory corruption, use-after-free, information
disclosure, or privilege escalation has been demonstrated.

Suggested fix direction:
Reject sizes that cannot be represented safely by the subsequent TTM
page-table allocation before entering ttm_sg_tt_init(), or otherwise ensure
that the allocation failure occurs without triggering the >INT_MAX warning.

Reproducer:
A small fixed-parameter C reproducer is available and can be shared with
maintainers on request. It is not included in this public posting.

--000000000000ae08ad06635c0d05
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Reporter: Kaiyu Xie<br><br>Affected version:<br>- Reproduc=
ed on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.<br>- Har=
dware: AMD Radeon AI PRO R9700, gfx1201.<br>- The complete trigger has not =
yet been rerun on Linux v7.4.<br><br>Summary:<br>An oversized AMDGPU_GEM_CR=
EATE bo_size reaches ttm_sg_tt_init(), which attempts an allocation larger =
than INT_MAX and triggers the warning in __kvmalloc_node_noprof(). The allo=
cation subsequently fails and TTM reports a page-table allocation failure.<=
br><br>Observed trace:<br>=C2=A0 =C2=A0 WARNING: mm/slub.c:6765 at __kvmall=
oc_node_noprof+0x598/0x7f0<br>=C2=A0 =C2=A0 ttm_sg_tt_init+0x27a/0x400 [ttm=
]<br>=C2=A0 =C2=A0 amdgpu_ttm_tt_create+0x2bb/0x3a0 [amdgpu]<br>=C2=A0 =C2=
=A0 ttm_tt_create+0x1b9/0x3c0 [ttm]<br>=C2=A0 =C2=A0 ttm_bo_handle_move_mem=
+0x481/0x610 [ttm]<br>=C2=A0 =C2=A0 ttm_bo_validate+0x263/0x4d0 [ttm]<br>=
=C2=A0 =C2=A0 ttm_bo_init_reserved+0x407/0x520 [ttm]<br>=C2=A0 =C2=A0 amdgp=
u_bo_create+0x89c/0x1330 [amdgpu]<br>=C2=A0 =C2=A0 amdgpu_bo_create_user+0x=
e9/0x180 [amdgpu]<br>=C2=A0 =C2=A0 amdgpu_gem_create_ioctl+0x542/0xc00 [amd=
gpu]<br>=C2=A0 =C2=A0 ...<br>=C2=A0 =C2=A0 [TTM] Failed allocating page tab=
le<br><br>Expected behavior:<br>An unreasonably large user-requested BO sho=
uld be rejected cleanly, or fail with an ordinary allocation error, without=
 reaching the &gt;INT_MAX kvmalloc warning.<br><br>Actual behavior:<br>The =
request reaches the allocator warning before failing with ENOMEM.<br><br>Im=
pact:<br>This report is limited to the observed oversized-allocation WARNIN=
G and failed BO creation. No memory corruption, use-after-free, information=
 disclosure, or privilege escalation has been demonstrated.<br><br>Suggeste=
d fix direction:<br>Reject sizes that cannot be represented safely by the s=
ubsequent TTM page-table allocation before entering ttm_sg_tt_init(), or ot=
herwise ensure that the allocation failure occurs without triggering the &g=
t;INT_MAX warning.<br><br>Reproducer:<br>A small fixed-parameter C reproduc=
er is available and can be shared with maintainers on request. It is not in=
cluded in this public posting.<br></div>

--000000000000ae08ad06635c0d05--
