Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBA1606A699
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 13:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=simple-co.de header.i=@simple-co.de header.a=rsa-sha256 header.s=201801 header.b=ZA54YoZB;
	dkim=pass (2048-bit key) header.d=simple-co.de header.i=@simple-co.de header.a=rsa-sha256 header.s=201801 header.b=ZA54YoZB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2441112F86;
	Fri,  4 Dec 2026 13:56:25 +0000 (UTC)
Received: from mail.bin-co.de (mail.bin-co.de [37.120.183.211])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80A18112F3D
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 12:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=simple-co.de;
 s=201801; t=1796388679;
 bh=QmTmiNAShhVxi1pPTgDBvd/0hyiHXQzwtyTt4x2SqrA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=ZA54YoZB8mZTu68kL5W7uI6g2CuW4T8nz6Lu8n1bZRSWBpW1LipKRMLXKUZqnNcQr
 ZG1Ez6bo4VBpr2QAk2JHu76YYl87zI/JEL/DlLunweLqKkOuNpzglenoY60aKjcRK4
 dbKV9XtvqIzXITgd6IbtxPjxSAe4/lFoSdEp38Fu5RtUvICPCKfQ50WhVcGbeGtiEg
 uryJSI1mnOUe+6O5QbEve2s7SW2VldU8TTguVBq5sbletU+pTvJV4tlngXAGLQ++DY
 z1Bps0dYzv5PLqggeJMtWIV/4rfipA+RGbysm8K2jBNBl+n65XLbPN8bFT1X2KujOF
 lZ89FRyjBhCuw==
Received: from localhost (localhost [127.0.0.1])
 by mail.bin-co.de (Postfix) with ESMTP id D1D5517F364;
 Fri, 04 Dec 2026 13:51:19 +0100 (CET)
X-Virus-Scanned: Debian amavis at v2202603343726440230.luckysrv.de
Received: from mail.bin-co.de ([127.0.0.1])
 by localhost (mail.bin-co.de [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fsrDFECw9bY3; Fri,  4 Dec 2026 13:51:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=simple-co.de;
 s=201801; t=1796388679;
 bh=QmTmiNAShhVxi1pPTgDBvd/0hyiHXQzwtyTt4x2SqrA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=ZA54YoZB8mZTu68kL5W7uI6g2CuW4T8nz6Lu8n1bZRSWBpW1LipKRMLXKUZqnNcQr
 ZG1Ez6bo4VBpr2QAk2JHu76YYl87zI/JEL/DlLunweLqKkOuNpzglenoY60aKjcRK4
 dbKV9XtvqIzXITgd6IbtxPjxSAe4/lFoSdEp38Fu5RtUvICPCKfQ50WhVcGbeGtiEg
 uryJSI1mnOUe+6O5QbEve2s7SW2VldU8TTguVBq5sbletU+pTvJV4tlngXAGLQ++DY
 z1Bps0dYzv5PLqggeJMtWIV/4rfipA+RGbysm8K2jBNBl+n65XLbPN8bFT1X2KujOF
 lZ89FRyjBhCuw==
Received: from deepblue.zlan.intra (wan.zappel.net [IPv6:2a02:8106:4:c300::1])
 (Authenticated sender: zappel@simple-co.de)
 by mail.bin-co.de (Postfix) with ESMTPSA id 1AB2F17F363;
 Fri, 04 Dec 2026 13:51:19 +0100 (CET)
From: Armas Spann <zappel@simple-co.de>
To: Felix.Kuehling@amd.com
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com,
 christian.koenig@amd.com, Armas Spann <zappel@simple-co.de>
Subject: Re: [PATCH v2 0/9] drm/amdgpu/amdkfd: fix MES queue lifecycle on
 multi-GPU
Date: Fri,  4 Dec 2026 13:51:17 +0100
Message-ID: <20261204125117.10185-1-zappel@simple-co.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <17841288-f20c-4903-a734-c347a0024264@amd.com>
References: <20261125141933.154222-1-zappel@simple-co.de>
 <17841288-f20c-4903-a734-c347a0024264@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 13:56:23 +0000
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felix,

thank you for looking at this, and for the clear answer.

On 2026-12-03, Felix Kuehling wrote:
> cwsr_enable=0 is not a supported configuration. The option exists purely
> for triaging firmware problems. You should never run with this on
> production systems. I will not consider patches that try to workaround
> lack of CWSR. It's a fundamental feature of our compute queue
> architecture that's necessary to support arbitrarily long-running wave
> fronts.

Understood. I did not know that cwsr_enable=0 is a triage-only setting.
I took the failure I saw with it for a driver problem and built a series
around it, including a patch that overrides the option. That was the
wrong conclusion, and the mistake is mine. The system runs with the
default again, and I am dropping that patch and everything in the
series that argued from a system without CWSR. Please disregard v1 and
v2 as posted.

> > Separately, KFD frees queue storage (MQD, doorbell id, gang context)
> > before MES has confirmed the removal. A REMOVE_QUEUE that completes
> > late writes the queue state back into an MQD that has been given to the
> > next queue. This is a use-after-free on the firmware side.
>
> That sounds like a legitimate bug that should be addressed. Please send
> a patch series that addresses that issue separately.

Will do. I am preparing it as a new series rather than a v3, so that it
stands on its own: eight patches, limited to the lifetime of queue
storage against MES (MQD, doorbell and SDMA ids, gang context, write
pointer mapping, user buffer references), with nothing about CWSR in
it. It is rebased on current amd-staging-drm-next, and its commit
messages describe the problem from the code, not from my earlier setup.

One thing I want to say up front, so that it does not look better than
it is: with the default configuration I have no reproducer for a MES
command that fails or times out. The new series will say which paths I
could exercise on my hardware (process teardown, GPU reset with a KFD
process alive, suspend and resume) and which ones are covered by review
and build testing only. I will post it once those runs are done, and
will Cc you.

Thanks again for taking the time, and for pointing me in the right
direction.

Regards,
Armas
