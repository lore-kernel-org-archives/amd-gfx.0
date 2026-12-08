Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77511606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=medichon.fr header.i=@medichon.fr header.a=rsa-sha256 header.s=ovhmo3801317-selector1 header.b=O/uC+YSl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08F451121C0;
	Wed,  9 Dec 2026 13:56:34 +0000 (UTC)
X-Greylist: delayed 2146 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 14:54:54 UTC
Received: from 7.mo561.mail-out.ovh.net (7.mo561.mail-out.ovh.net
 [46.105.57.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AFC1891B8
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 14:54:54 +0000 (UTC)
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.249.113])
 by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4jkLgZ3bcFz60K1
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 14:19:06 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-fqqbg (unknown [10.110.178.103])
 by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 02FFBC1C5D;
 Tue,  8 Dec 2026 14:19:05 +0000 (UTC)
Received: from medichon.fr ([37.59.142.114])
 by ghost-submission-7ccd8bbbb6-fqqbg with ESMTPSA
 id g4d0M9kRGGsooioAh8RzYA
 (envelope-from <abo@medichon.fr>); Tue, 08 Dec 2026 14:19:05 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-114S0082933905d-6e7d-4a80-8a90-e82b47dec91b,
 B27109430BD5F8CAFF4E87B559BFA3AE1727CC5D) smtp.auth=abo@medichon.fr
X-OVh-ClientIp: 88.190.90.129
Message-ID: <f04cd787-0732-45b9-9574-d71dedde75ac@medichon.fr>
Date: Tue, 8 Dec 2026 15:19:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: fix string format compiler warning in
 jpeg_v2_5_sw_init
To: alexander.deucher@amd.com, christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org
References: <20261123231150.26328-1-abo@medichon.fr>
 <20261125161108.214299-1-abo@medichon.fr>
Content-Language: en-US, fr
From: Arnaud Bonnet <abo@medichon.fr>
In-Reply-To: <20261125161108.214299-1-abo@medichon.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 1286340643906871028
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTFc0FPvvgnEZ5efatGmXnfwaYd4BLkxM85E9vaHRKGFBzOzOxNzFbyzKeZRhjvsRfL8+a0VUkgb2FM0+UTFKwtfrwywN0jUW0M2vafZyiGIJOdQtaYc3TxBuAixJvz8YEwOln+FoYXr8DCvFjI8vRlIRhocFWMEo8UOkBXCkKMmY2LYtWSU7YzcE1ZYs/yCwl9Uvfozl11Wj9AGlh1qwwtyaMgW5dbrr6VE9YZ4Ysfe9sJV7udoTNwUkSQxppj2O3iRh1sSNNaqq0X5AEsge3j5DUX6UG49UpdHK7fDPrt+TuLEH4X2RxdQrYTiGtQkhRZChUS2DHaJELhJbWuR2PvwCOnj0qOSXu4Sm+a01XW5vtPZjMAGZHzXVptEAALeVh/T01QlJIAK7mz7fU1zKemQKDwqW4afYxZHxbWj9fHz+jjxYZ11T5qyJsR/jj4L8b7rsJBTC86j5oCrr8BScr6uZILxK7AOoWT3/K7fOLhWQYdOif4W5sJXjGLV/Mlsp2Dg64di87o/LTKgW7Y6wvHMszDiUnlHmWhZ8ApQO1IdvJ7JcN3JV4AhpEDjS7GjGRJz6jzISRlfK6WZusKRiap9Ja8SX75qODC2ZieqEe5UVqmoNICTszj+5yrIvDiWNEtcCnMdA0r/+4NRL1hx5C69EQ6RzAiVluVVNgZsatGmSQ
DKIM-Signature: a=rsa-sha256; bh=/xn++eFvKOlLv3lZrbh/0IbcucmRTz6zDKYTdqXSqU0=; 
 c=relaxed/relaxed; d=medichon.fr; h=From;
 s=ovhmo3801317-selector1; t=1796739546; v=1;
 b=O/uC+YSlPBmFw+BQpjMQsFz1cIrjVAD/+cbSbdwVWnZH/On+ZHdmFHeFyfxv97Jr75Y1mQcL
 32eOZgyprILD1rYnVwb0ao919sctQyTV0RRzNtGpLGRtUfVIYCVPgG6psCDpW2UcnMmN3tQ31+b
 X2g2zEs9YdtCQvo38DJ/387evCrDWSELRAtFAXm62GBwI/BziGL+f4YCOAZcbXsAdaTM4i0MggH
 SZBuGtQirumppm/RWbKhBGNaeJiDeHlnAPi9KeBL1bqG392i3hyGaN//l8rBaJZDqoY/2LiP6zT
 4YOWlNgnWIHm1ReSHBTH9/sB3utPHMZDlal1CjnL7Q4OQ==
X-Mailman-Approved-At: Wed, 09 Dec 2026 13:56:33 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 5:11 PM, Arnaud Bonnet wrote:
> drivers/gpu/drm/amd/amdgpu/jpeg_v2_5.c: In function ‘jpeg_v2_5_sw_init’:
> drivers/gpu/drm/amd/amdgpu/jpeg_v2_5.c:152:68: warning: ‘%d’ directive output may be truncated writing between 1 and 11 bytes into a region of size 7 [-Wformat-truncation=]
>   152 |                 snprintf(ring->name, sizeof(ring->name), "jpeg_dec_%d", i);
>       |                                                                    ^~
> drivers/gpu/drm/amd/amdgpu/jpeg_v2_5.c:152:58: note: directive argument in the range [-2147483641, 254]
>   152 |                 snprintf(ring->name, sizeof(ring->name), "jpeg_dec_%d", i);
>       |                                                          ^~~~~~~~~~~~~
> drivers/gpu/drm/amd/amdgpu/jpeg_v2_5.c:152:17: note: ‘snprintf’ output between 11 and 21 bytes into a destination of size 16
>   152 |                 snprintf(ring->name, sizeof(ring->name), "jpeg_dec_%d", i);
>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Hi,

I still get this on linux-next and drm-tip, and after looking around for
history I noticed this warning was disabled in DRM until last year.
Should the fix rather be to make the amdgpu makefile not warn on this
again, something like:

diff --git a/drivers/gpu/drm/amd/amdgpu/Makefile b/drivers/gpu/drm/amd/amdgpu/Makefile
index 6a5ce2b89378..0cd4cf8d99ea 100644
--- a/drivers/gpu/drm/amd/amdgpu/Makefile
+++ b/drivers/gpu/drm/amd/amdgpu/Makefile
@@ -45,7 +45,7 @@ ccflags-y := -I$(FULL_AMD_PATH)/include/asic_reg \
        -I$(FULL_AMD_PATH)/ras/ras_mgr

 # Locally disable W=1 warnings enabled in drm subsystem Makefile
-subdir-ccflags-y += -Wno-override-init
+subdir-ccflags-y += -Wno-override-init -Wno-format-truncation
 subdir-ccflags-$(CONFIG_DRM_AMDGPU_WERROR) += -Werror

 amdgpu-y := amdgpu_drv.o

As said in the patch I merely copied the solution used by 0ea554455542.
In case there is a doubt this is *not* the warning fixed by the commit
in Fixes tag, as that one did raise Wformat-overflow instead.

Thanks,
Arnaud
