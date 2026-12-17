Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9FF606A332
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=RfZLhmF3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4F32112FA6;
	Fri, 18 Dec 2026 09:08:55 +0000 (UTC)
Received: from mail2-relais-roc.national.inria.fr
 (mail2-relais-roc.national.inria.fr [192.134.164.83])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5EB910E107
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 19:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inria.fr; s=dc;
 h=date:from:to:cc:message-id:in-reply-to:references:
 subject:mime-version:content-transfer-encoding;
 bh=9qyon9rAo4qhV239cmsXTruHxadq8AqVDvdddDpcp0k=;
 b=RfZLhmF30r7+KpvhFZwSudkQ8ccg4akXh69xezRcybuVA4FXhyMwc3CB
 mEnSqFbQm080lhuPRwKQp+PiONZFXboyjBa1MXtZVIfRyJ3VQOqAKQzHa
 8qc1fdfJP0ErO+8wJRRId0l2Qoyjena7q386iKDeG2upKJhCgYGwvGjt0 c=;
X-CSE-ConnectionGUID: x/kOXwFwSDKrET5Xx6hGnA==
X-CSE-MsgGUID: 7zL5o0AISOaB8/U8rynX0w==
Authentication-Results: mail2-relais-roc.national.inria.fr;
 dkim=none (message not signed) header.i=none;
 spf=Pass smtp.mailfrom=zakaria.belkadi@inria.fr;
 spf=None smtp.helo=postmaster@zcs2-store8.inria.fr
Received-SPF: Pass (mail2-relais-roc.national.inria.fr: domain of
 zakaria.belkadi@inria.fr designates 128.93.142.6 as permitted
 sender) identity=mailfrom; client-ip=128.93.142.6;
 receiver=mail2-relais-roc.national.inria.fr;
 envelope-from="zakaria.belkadi@inria.fr";
 x-sender="zakaria.belkadi@inria.fr"; x-conformance=spf_only;
 x-record-type="v=spf1"; x-record-text="v=spf1
 ip4:128.93.142.0/24 ip4:192.134.164.0/24 ip4:128.93.162.160
 ip4:128.93.162.3 ip4:128.93.162.88 ip4:128.93.162.27 mx ~all"
Received-SPF: None (mail2-relais-roc.national.inria.fr: no sender
 authenticity information available from domain of
 postmaster@zcs2-store8.inria.fr) identity=helo;
 client-ip=128.93.142.6;
 receiver=mail2-relais-roc.national.inria.fr;
 envelope-from="zakaria.belkadi@inria.fr";
 x-sender="postmaster@zcs2-store8.inria.fr";
 x-conformance=spf_only
X-ThreatScanner-Verdict: Negative
IronPort-Data: A9a23:o84SPalbm7eS8wORS6plBijo5gwKJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xIWUT3VPvmNMGShetB2O9vj8xhVsJTQxodkSQs6rH8yEi4T+ZvOCOrFEkqhZCn6wu/rHBs2t
 Z1GAjXjBJlpFSGE/k/F3pzJ9yQUOXSgH+KkYAL8EnkvA1ciFGF60UgLd9cR2uZAmcK+Dx6Gp
 eT8qsjePE7N8zNvOwr40YrawP9UlKq04mJwUmAWP6gR4gaEziZNVvrzGInqR5fGatkMdgKFb
 72bpF2J1jux1wsgDNqjjoH6fiUiKpbOPRKDg2ZhQKOrhB5PvEQais7X49JBAav/o2zhc+FZk
 L2hh7TpIesaFvSkdNAmbvVtO30W0ZtuqOaWeyDn2SCk5xaun3PEm52CBaytVGES0r4f7Wpmr
 JT0JN2RB/wqai3fLL+TE4FRasofwMbDLMQcnUF/4y7iIdU8bKyec7WU5fBe9WJl7ixONa62i
 8sxezF0NlHbfxpVNwdRCZQkne7uiGOXnz9w8QjF4/tspTGPlkovuFTuGIK9ltiiV8xWl1yZr
 yTM8mD6Cx0bHN2Z0zuMtHy27gPKtXiiAdpCSO3oqJaGhnXM1EhOD0U/dGCcqNPpzXPuQcNZG
 xQLr39GQa8asRbDosPGdxS8rW6IswMXW9dKO+I/4QCJjKHT5m6xDWgeTyVdadUg8swxSDor2
 XeAmt+vDjtq2JWcTX+N/7GYoCn0NSUIJm8PfwcNSAdD6N7myKk6ix6KQdhzOKq0lcHuXz/qz
 j2GoTM9m7ILy8kR2M2GEUvvkTm3/N3SUgkv61WRX2S/7wo/apTNi5GU1GU3JM1odO6xJmRtd
 lBf8yRCxIjizK1hlRBhhM0fF6rzou2ZNyfR0RhuGYMg/nKj4RZPuGyWDC5WfC9U3gQsIVcFo
 3M/fStQ4oVSNT2kd8ebpqqvXt8yw/GI+cvND5jpUzaFXnS9mMJrMs2jiY58El0BSHQRrJw=
IronPort-HdrOrdr: A9a23:VFm+o64mAV9FGtWw1gPXwBjXdLJyesId70hD6qm+c3Bom6uj5q
 WTdZUgpH3JYVkqM03I9errBEDEex3hHP1OkOos1NWZMzUO0VHARL2Kr7GC/9SKIU3DH5tmpN
 9dmt9FeaTN5DZB4PoSmDPIdOrIl+P3lJyAtKPsz3NnVgkvT6179Q92BkKlHlZ3SwlNDYc4Ep
 303Lsgmwad
X-Talos-CUID: 9a23:gjDGf2DQmGILQ/n6Ezkg92kkBe46SVH+1lrsfn+oV2ZGTpTAHA==
X-Talos-MUID: 9a23:cv9LnQmWRqHyaogQzU1+dno9JuM15PyHKXsqmL9W/PTULz12C2+C2WE=
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; d="scan'208";a="311084886"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDFW/pI2Eh6PPRmB3ExH5NTGH2wJfKnFJC6FpD?=
 =?us-ascii?q?BndnPMlJSL6eqIoZIe0iOAgWQLCCDVtvMTfaiYMOhnfDNQK2/n7HLvJC?=
 =?us-ascii?q?6DAxdHKRtZKI+7Efcnxlm56ttbgtYoiugE4ulHqjdLO7XkIxz+eFG2Qj?=
 =?us-ascii?q?2FevUSGvwqhfBV8GMW9owksA=3D=3D?=
Received: from zcs2-store8.inria.fr ([128.93.142.6])
 by mail2-relais-roc.national.inria.fr with ESMTP; 17 Dec 2026 20:06:06 +0100
Date: Thu, 17 Dec 2026 20:06:06 +0100 (CET)
From: Zakaria Belkadi <zakaria.belkadi@inria.fr>
To: Alex Deucher <alexdeucher@gmail.com>
Cc: Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
Message-ID: <2125637660.338463.1797534366487.JavaMail.zimbra@inria.fr>
In-Reply-To: <CADnq5_OwECh+HnkPYU_KETr9tBRyUgh2GApi9Y4oFmT6RdAXGA@mail.gmail.com>
References: <20261216212923.29653-1-zakaria.belkadi@inria.fr>
 <b3a9fdbf-4693-447f-b50a-6c67f72dde45@amd.com>
 <CADnq5_OwECh+HnkPYU_KETr9tBRyUgh2GApi9Y4oFmT6RdAXGA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: Reject userptr BOs in
 amdgpu_cs_find_mapping()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Mailer: Zimbra 10.1.23_GA_4906 (ZimbraModernWebClient - GC158
 (Android)/10.1.23_GA_4906)
X-Zimbra-Message-Verification: hash=SHA256;
 guid=MzAyMmU1OTY3NjIwYzhmZWViMTdjM2YxZmI0YWFmODIxZjJhZWI0YWE5M2IzZGExMmNjNjJjYzdiMWJiYTg4MA==
Thread-Topic: drm/amdgpu: Reject userptr BOs in amdgpu_cs_find_mapping()
Thread-Index: TL2aKZrgj++bjE3QsWawpbc/RI/Y9Q==
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian and Alex,

Sashiko noted that in my patch the userptr check reads
(*bo)->tbo.ttm before the dma_resv_locking_ctx() check, so the BO
may not be reserved yet. Should I move it after that check? Or is it fine as is?

Regards,
Zakaria
