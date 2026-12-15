Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7ED6606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=extraqube.com header.i=@extraqube.com header.a=rsa-sha256 header.s=resend header.b=iRXQPdzU;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=mAmWT7U9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50597112670;
	Wed, 16 Dec 2026 09:39:30 +0000 (UTC)
X-Greylist: delayed 451 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 15:15:01 UTC
Received: from e234-51.smtp-out.ap-northeast-1.amazonses.com
 (e234-51.smtp-out.ap-northeast-1.amazonses.com [23.251.234.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A044610E2D0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=extraqube.com; t=1797347249;
 h=From:To:Cc:Reply-To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=9WrActb3XLUSub668SjAIXQsLDQ87Y9KuexBY+oo4qA=;
 b=iRXQPdzUD+x0JoQnDLLq5M/IugOJGr7ce8PxqxzK32jfwN1ETY27Ln0pIQkXR4NK
 hS+8FalOnH4mVooVsEUKDdCOxjMbpMXWDqi7nVLQ7fx9HGPUKOFiKxXbRYQfhFfL8Zq
 X/kuwFLdrnc9x4VH9u9t+d8d8eLllA8vBqjDlUaA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797347249;
 h=From:To:Cc:Reply-To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=9WrActb3XLUSub668SjAIXQsLDQ87Y9KuexBY+oo4qA=;
 b=mAmWT7U9CF4LU7pfxpeRqmVDsOhB5gmwndPlN8ndELLlFdPxpG4wTBJfmNYeDapR
 M7PScnVjA9z+ZMmVypjQHX+HpiYBgy8QQBpXvbxju8EkxwUh4kRh4vrySgTFYEtF+Bd
 dLplNSBN1/5o5Jk3vWOdFlOcjaOiDb7vSWW1/8GI=
From: ExtraQube <contact@extraqube.com>
To: amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com
Subject: drm/amdgpu: reset_method=5 (BACO) is rejected at load since
 AMD_RESET_METHOD_LINK was added
Message-ID: <010601a27a3e8a1d-fe06305b-82fb-4091-8586-067891a3cc2b-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 15:07:28 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.sKoJahzMsSo/h/ic7pdO9lEkhYFCbbX7rTtjv/dWxRZvOq+uNd0Byy4eDwJ4LSLHk1udYSuVpC/OiULxtS4LJZticT4yzMR9vN1r14I1rx4adjssx/f4xCN8n8nV1xz1lZtdrWkqtSlLtAj1gXdI6cZcOzWwUhf+46ZApGEQ9bl52SU7nwbxbleT/3wPdErX:1.ap-northeast-1.tL27A1JIpKR2Y51a8BkHZBekDcSR82jwOhKrSwgRw2U=:AmazonSES
X-SES-Outgoing: 2026.12.15-23.251.234.51
X-Mailman-Approved-At: Wed, 16 Dec 2026 09:39:08 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: contact@extraqube.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Since AMD_RESET_METHOD_LINK was added to enum amd_reset_method
(amdgpu_reset.h), the values are LINK =3D 4, BACO =3D 5 and PCI =3D 6.
Two places still use the older numbering, where BACO was 4:

1. amdgpu_device_check_arguments() still rejects
   amdgpu_reset_method > 4=
 with "invalid option for reset method,
   reverting to default". So amdgpu=
.reset_method=3D5 (BACO) cannot be
   set on the kernel command line or in =
modprobe options. Writing 5
   to /sys/module/amdgpu/parameters/reset_metho=
d after the module has
   loaded is accepted, and GPU recovery then uses =
BACO as expected.

2. MODULE_PARM_DESC(reset_method, ...) in amdgpu_drv.c =
still reads
   "4 =3D baco/bamaco". A user who follows it selects LINK. On =
our
   Navi 22 card LINK is not supported, so the driver falls back to
   mode1.

The upper bound of 4 looks like it dates from when BACO was the =
last
selectable method and PCI (then 5) was deliberately excluded. With
LINK inserted, the equivalent bound is now AMD_RESET_METHOD_BACO.

Seen on the 7.0.14 kernel shipped by Proxmox VE, and the same code is
in mainline master as of 741be8d29b7e (2026-12-14). Hardware: Radeon
RX 6700 XT (Navi 22, 1002:73df). Our use case is a card passed
through to a KVM guest with vfio-pci: mode1 reset fails on this card
there, so BACO is the only reset method that works for us. We
currently set it through sysfs after load as a workaround.

A possible fix:

-	if (amdgpu_reset_method < -1 || amdgpu_reset_method > 4) {
+	if (amdgpu_reset_method < -1 || amdgpu_reset_method > =
AMD_RESET_METHOD_BACO) {

-MODULE_PARM_DESC(reset_method, "GPU reset method=
 (-1 =3D auto (default), 0 =3D legacy, 1 =3D mode0, 2 =3D mode1, 3 =3D =
mode2, 4 =3D baco/bamaco)");
+MODULE_PARM_DESC(reset_method, "GPU reset =
method (-1 =3D auto (default), 0 =3D legacy, 1 =3D mode0, 2 =3D mode1, 3 =
=3D mode2, 4 =3D link, 5 =3D baco/bamaco)");

Whether LINK (4) should be =
user selectable at all is your call. If it
should not be, the check also =
needs to reject 4.

We are not sending this as a formal patch because we =
cannot add a
personal Signed-off-by here. Please feel free to take the =
change as
your own.

Thanks,
ExtraQube
https://extraqube.com
