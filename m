Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF890606A684
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 11:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=damsy.net header.i=@damsy.net header.a=ed25519-sha256 header.s=v1-ed25519-20261120 header.b=fJ0GixVa;
	dkim=pass (2048-bit key) header.d=damsy.net header.i=@damsy.net header.a=rsa-sha256 header.s=v1-rsa-20261120 header.b=hLqvLSPx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A26810E663;
	Wed,  9 Dec 2026 11:32:11 +0000 (UTC)
Authentication-Results: gabe.freedesktop.org;
	dkim=permerror (0-bit key) header.d=damsy.net header.i=@damsy.net header.b="fJ0GixVa";
	dkim=temperror (0-bit key) header.d=damsy.net header.i=@damsy.net header.b="hLqvLSPx";
	dkim-atps=neutral
Received: from jeth.damsy.net (jeth.damsy.net [51.159.152.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6650B10E5B4;
 Wed,  9 Dec 2026 11:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261120; d=damsy.net;
 c=relaxed/relaxed; r=y; 
 h=From:To:Subject:Date:Message-ID; t=1796815912; bh=J8CmH/RndsrPx2RS/KXvIOq
 nuA954FY8Uwi+Q5beYCY=; b=fJ0GixVaNjhaf1sBbe6edrXJQseGYT4brBqZ4Jvl0Ni7LwSHsK
 rMuKb67Ph4KHYgvr6zP2TEFtTuWrRqDiXpCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261120; d=damsy.net;
 c=relaxed/relaxed; r=y; 
 h=From:To:Subject:Date:Message-ID; t=1796815912; bh=J8CmH/RndsrPx2RS/KXvIOq
 nuA954FY8Uwi+Q5beYCY=; b=hLqvLSPxLNyrqN2hTKa4u/cJzBkEv9nKsdHSZcQf6EAegpVvQH
 hDt5lDRtGfnDge3aI2xPHZtvHe20H6/RY7fwBM+IHQJFt3+3kDkg2T/1dqwDII7ueO63EnjLL/7
 lTYB3FRRwZykEK1nbFqlq//ys8kuCEDJlXh2yFRQORHZp+k1E1Q9T/L9+e0DT4Ywk5ZxHsLNLmG
 mbVaH8DLTxOKmaJdVizw6VECRLSX1MVpAbZdNKJ+BKwc2/EeSmxnKZej+2++BHDfy8JiMT/9z6W
 Mjkk+EpX/roc6Qg6+x7mnXMViAQX723zfpQ3rxI1v/juVh8MFxhAXRWO7FQOOzAliFw==;
Message-Instance: m=1; h=sha256:neukXp3NFdHPJRnoxcACQ6OvkuqCZj4oXcp4VgVB
 b50=:+5IIh7k/6eWvXl+NYab+Vklak3P1lub7KfW5p0XBHqI=;
DKIM2-Signature: i=1; m=1; t=1796815912; d=damsy.net; mf=PHBpZXJyZS1lcmlj
 QGRhbXN5Lm5ldD4=; rt=PGFsZXhhbmRlci5kZXVjaGVyQGFtZC5jb20+,PGNocmlzdGlhbi5r
 b2VuaWdAYW1kLmNvbT4=,PGxlLm1hQGFtZC5jb20+,PGxpam8ubGF6YXJAYW1kLmNvbT4=,PHBp
 ZXJyZS1lcmljLnBlbGxvdXgtcHJheWVyQGFtZC5jb20+,PHNpbW9uYUBmZndsbC5jaD4=,PGFp
 cmxpZWRAZ21haWwuY29tPg==,PG1hdHRzdDg4QGdtYWlsLmNvbT4=,PGFtZC1nZnhAbGlzdHMu
 ZnJlZWRlc2t0b3Aub3JnPg==,PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+,PGdw
 ZWFuQG5ldGZsaXguY29tPg==,PGprYXRhcmlhQG5ldGZsaXguY29tPg==,PGxpbnV4LWtlcm5l
 bEB2Z2VyLmtlcm5lbC5vcmc+; s=v2-mldsa44-20261103:mldsa44:4ifwE+fuHmDwCiFV
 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|v2-ed25519-20261120:
 ed25519-sha256:FnIpWZQTKrRZhph57NgxKCgSECK6CIqWtXUM6bNtr3cFNv/lRk4Ne32RrQdU
 GfIWd86XOQvr3zqhLapgfZNUBQ==|v2-rsa-20261120:rsa-sha256:hLdllna8Et1AZQYP
 0LLOqjQlXU0gbEcQR24OaougSPAn88v0IWxJSAO0CxeqA8/K6fCP1E8seFunZtaBBRF7m+px
 z5LXkNnDsEmxu97qs+diQBjyDdL+2xrQKNqBvY2XS4UMVKXMqrsDSCGHYHRyKIQUj82WZZdQ
 12EQKjkD6mJOtylkDPELWgBLvnhgotJXInkce3aY4M4nvC3M3PVh0piVj8sECobYQ6dFrBvp
 vA0vGZSVDd4Llqd3ym059ckXzM0ARdcNUigAF0+e8Pxk66wOQdlgq/VuL/naqqAfHYzxhGGq
 8TzOkdWGDFi92UglVbEIHSNAX+xf2ddsNVBB1w==;
Message-ID: <ea8cdb14-21f7-4379-9ca1-620e4b946b18@damsy.net>
Date: Wed, 9 Dec 2026 12:31:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/amdgpu: devcoredump and reset fixes
To: Matt Turner <mattst88@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Gregoire Pean <gpean@netflix.com>,
 Jatin Kataria <jkataria@netflix.com>
References: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
Content-Language: fr
From: Pierre-Eric Pelloux-Prayer <pierre-eric@damsy.net>
In-Reply-To: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Le 02/12/2026 à 23:34, Matt Turner a écrit :
> Three small fixes found while working on the amdgpu devcoredump.
> 
> Patch 1 fixes reading the IB contents into the devcoredump: a NULL
> dereference for PRT mappings and purged BOs, a wrong offset for
> mappings that don't start at the beginning of their BO, no bounds
> check of the IB against its mapping, and clobbering abo->kmap.
> 
> Patch 2 clears the JPEG and VCN1 IP dump pointers after freeing them,
> as the other VCN versions already do.
> 
> Patch 3 skips the MES legacy queue unmap during a GPU reset, as the
> KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
> queue to recovery.

The series is 'Acked-by: Pierre-Eric Pelloux-Prayer 
<pierre-eric.pelloux-prayer@amd.com'.

Thanks!

Pierre-Eric


> 
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> Matt Turner (3):
>        drm/amdgpu: fix IB content read in the devcoredump
>        drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers
>        drm/amdgpu: don't unmap legacy queues through MES during reset
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 67 ++++++++++++++++--------
>   drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |  8 +++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c         |  1 +
>   drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c            |  1 +
>   4 files changed, 56 insertions(+), 21 deletions(-)
> ---
> base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
> change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
> 
> Best regards,
> --
> Matt Turner <mattst88@gmail.com>

